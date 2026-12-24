import 'dart:async';
import 'dart:io';

import 'package:billetudo/core/database/app_database.dart';
import 'package:billetudo/core/database/database_connection.dart';
import 'package:billetudo/core/di/injection.dart';
import 'package:billetudo/core/l10n/gen/app_localizations.dart';
import 'package:billetudo/core/router/app_router.dart';
import 'package:billetudo/core/theme/app_theme.dart';
import 'package:billetudo/features/debts/presentation/cubit/debt_form_cubit.dart';
import 'package:billetudo/features/debts/presentation/cubit/debt_opening_link_selection.dart';
import 'package:billetudo/features/debts/presentation/pages/debt_form_page.dart';
import 'package:billetudo/features/debts/presentation/widgets/debt_amount_hero_field.dart';
import 'package:billetudo/features/debts/presentation/widgets/debt_link_existing_button.dart';
import 'package:billetudo/features/debts/presentation/widgets/debt_opening_linked_movement_band.dart';
import 'package:billetudo/features/debts/presentation/widgets/sheets/debt_initial_registro_sheet.dart';
import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// UI-2 of `link-existing-movement-to-new-debt`: the Crear deuda form wiring
/// for an already-registered movement used as the debt's opening record.
///
/// Driven through the real form + real cubit/repository over the real
/// PowerSync-backed [AppDatabase], off emulator. Only the movement picker is a
/// stub: it stands in for the route the form pushes and resolves with the
/// selection under test (or `null` to cancel), so the flow asserts what the
/// form does with that answer. `pumpAndSettle` is avoided after writes (the
/// loading spinner animates forever); I/O runs inside [WidgetTester.runAsync]
/// with bounded pumps, the `debt_form_start_date_widget_flow_test` pattern.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  drift.driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late DebtOpeningLinkSelection? nextSelection;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    await Supabase.initialize(
      url: 'https://test.supabase.co',
      publishableKey: 'test-anon-key',
    );
    final tempDir = await Directory.systemTemp.createTemp('billetudo_openlnk');
    addTearDown(() => tempDir.delete(recursive: true));
    await openPowerSyncDatabase(path: p.join(tempDir.path, 'test.sqlite'));
  });

  setUp(() {
    configureDependencies();
    nextSelection = null;
  });
  tearDown(getIt.reset);

  /// The PowerSync file persists across tests in this process, so wipe the
  /// tables this suite touches before each scenario.
  Future<void> clearTables() async {
    final db = getIt<AppDatabase>();
    await db.delete(db.transactions).go();
    await db.delete(db.debtEntries).go();
    await db.delete(db.debts).go();
    await db.delete(db.accounts).go();
  }

  Future<Account> seedAccount() async {
    final db = getIt<AppDatabase>();
    return db.into(db.accounts).insertReturning(
          AccountsCompanion.insert(
            name: 'Efectivo',
            type: AccountType.cash,
            currency: 'COP',
          ),
        );
  }

  Future<Transaction> seedMovement(
    Account account, {
    String? note,
    String? debtId,
    int amountMinor = 75000000,
  }) async {
    final db = getIt<AppDatabase>();
    final now = DateTime.now();
    return db.into(db.transactions).insertReturning(
          TransactionsCompanion.insert(
            accountId: account.id,
            amountMinor: amountMinor,
            currency: 'COP',
            type: EntryType.income,
            date: DateTime(now.year, now.month, now.day),
            note: drift.Value(note),
            debtId: drift.Value(debtId),
          ),
        );
  }

  Future<List<Debt>> readDebts() async {
    final db = getIt<AppDatabase>();
    return db.select(db.debts).get();
  }

  Future<void> pumpUntilFound(
    WidgetTester tester,
    bool Function() found, {
    String? reason,
  }) async {
    final deadline = DateTime.now().add(const Duration(seconds: 10));
    while (!found()) {
      if (DateTime.now().isAfter(deadline)) {
        fail('timed out waiting for: ${reason ?? 'condition'}');
      }
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 30)),
      );
      await tester.pump(const Duration(milliseconds: 30));
    }
  }

  Future<List<Debt>> pumpUntilDebts(
    WidgetTester tester,
    bool Function(List<Debt>) ready, {
    required String reason,
  }) async {
    final deadline = DateTime.now().add(const Duration(seconds: 10));
    while (true) {
      var debts = <Debt>[];
      await tester.runAsync(() async => debts = await readDebts());
      if (ready(debts)) {
        return debts;
      }
      if (DateTime.now().isAfter(deadline)) {
        fail('timed out waiting for: $reason');
      }
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 30)),
      );
      await tester.pump(const Duration(milliseconds: 30));
    }
  }

  /// Mounts the real create form behind a minimal GoRouter that owns the two
  /// route paths the form touches: the form itself and the opening-movement
  /// picker (stubbed). The form is pushed on top of a dummy home so its
  /// successful `pop()` has somewhere to land.
  Future<void> pumpNewDebtForm(WidgetTester tester) async {
    final router = GoRouter(
      initialLocation: '/inicio',
      routes: [
        GoRoute(
          path: '/inicio',
          builder: (context, state) => const Scaffold(body: SizedBox.shrink()),
        ),
        GoRoute(
          path: AppRoutes.newDebt,
          builder: (context, state) => BlocProvider(
            create: (_) {
              final cubit = getIt<DebtFormCubit>();
              unawaited(cubit.load(null));
              return cubit;
            },
            child: const DebtFormPage(),
          ),
        ),
        GoRoute(
          path: AppRoutes.debtOpeningLink,
          builder: (context, state) =>
              OpeningMovementPickerStub(onPick: () => nextSelection),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.binding.setSurfaceSize(const Size(420, 1800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        theme: AppTheme.light(),
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
    unawaited(router.push(AppRoutes.newDebt));
    await pumpUntilFound(
      tester,
      () => find.byType(DebtAmountHeroField).evaluate().isNotEmpty,
      reason: 'create form ready',
    );
  }

  /// Mounts the real edit form for [debtId] (no router needed: editing shows
  /// neither the link row nor the linked band).
  Future<void> pumpEditDebtForm(WidgetTester tester, String debtId) async {
    final cubit = getIt<DebtFormCubit>();
    unawaited(cubit.load(debtId));
    addTearDown(cubit.close);

    await tester.binding.setSurfaceSize(const Size(420, 1800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: BlocProvider<DebtFormCubit>.value(
          value: cubit,
          child: const DebtFormPage(),
        ),
      ),
    );
    await pumpUntilFound(
      tester,
      () => find.byType(DebtAmountHeroField).evaluate().isNotEmpty,
      reason: 'edit form ready',
    );
  }

  Future<void> enterName(WidgetTester tester) async {
    await tester.enterText(
      find.descendant(
        of: find.byKey(const ValueKey('name-new')),
        matching: find.byType(TextField),
      ),
      'Préstamo',
    );
    await tester.pump();
  }

  Future<void> enterAmount(WidgetTester tester, String digits) async {
    await tester.enterText(
      find.descendant(
        of: find.byType(DebtAmountHeroField),
        matching: find.byType(TextField),
      ),
      digits,
    );
    await tester.pump();
  }

  /// Taps the "enlazar" row and resolves the stubbed picker with
  /// [nextSelection] (null = the user cancelled).
  Future<void> linkFromPicker(WidgetTester tester) async {
    await tester.tap(find.byType(DebtLinkExistingButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('pick-stub'));
    await tester.pumpAndSettle();
  }

  DebtOpeningLinkSelection movementSelection({
    String transactionId = 't-mov',
    int amountMinor = 75000000,
    String? note = 'Sueldo',
    String? categoryName = 'Salario',
  }) =>
      DebtOpeningLinkSelection(
        transactionId: transactionId,
        amountMinor: amountMinor,
        date: DateTime(2026, 3, 10),
        note: note,
        categoryName: categoryName,
      );

  TextField heroField(WidgetTester tester) => tester.widget<TextField>(
        find.descendant(
          of: find.byType(DebtAmountHeroField),
          matching: find.byType(TextField),
        ),
      );

  testWidgets(
      'crear con movimiento enlazado: la hoja de registro inicial NO aparece '
      'y la deuda se persiste enlazada', (tester) async {
    late final Transaction movement;
    await tester.runAsync(() async {
      await clearTables();
      final account = await seedAccount();
      movement = await seedMovement(account, note: 'Sueldo');
    });

    await pumpNewDebtForm(tester);
    await enterName(tester);

    nextSelection = movementSelection(transactionId: movement.id);
    await linkFromPicker(tester);

    // The band replaces the row, the hero shows the movement's amount as a
    // read-only display, and the currency pill has no chevron.
    expect(find.byType(DebtOpeningLinkedMovementBand), findsOneWidget);
    expect(find.byType(DebtLinkExistingButton), findsNothing);
    expect(find.text('Sueldo'), findsOneWidget);
    expect(find.text('750.000'), findsOneWidget);
    expect(heroField(tester).readOnly, isTrue);
    expect(
      find.descendant(
        of: find.byType(DebtAmountHeroField),
        matching: find.byIcon(LucideIcons.chevronDown),
      ),
      findsNothing,
    );

    await tester.tap(find.text('Crear deuda'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.byType(DebtInitialRegistroSheet), findsNothing);

    final debts = await pumpUntilDebts(
      tester,
      (list) => list.length == 1,
      reason: 'the debt must be persisted',
    );
    expect(debts.single.principalMinor, 0);
    expect(debts.single.initialTransactionId, movement.id);

    // The movement gained only its debtId; nothing new was inserted.
    late final List<Transaction> transactions;
    await tester.runAsync(() async {
      final db = getIt<AppDatabase>();
      transactions = await db.select(db.transactions).get();
    });
    expect(transactions, hasLength(1));
    expect(transactions.single.debtId, debts.single.id);

    await pumpUntilFound(
      tester,
      () => find.byType(DebtFormPage).evaluate().isEmpty,
      reason: 'the form pops after a successful create',
    );
  });

  testWidgets('cancelar el picker no enlaza nada y no persiste la deuda',
      (tester) async {
    await tester.runAsync(() async {
      await clearTables();
      await seedAccount();
    });

    await pumpNewDebtForm(tester);
    await enterName(tester);

    nextSelection = null;
    await linkFromPicker(tester);

    expect(find.byType(DebtOpeningLinkedMovementBand), findsNothing);
    expect(find.byType(DebtLinkExistingButton), findsOneWidget);
    expect(heroField(tester).readOnly, isFalse);

    late final List<Debt> debts;
    await tester.runAsync(() async => debts = await readDebts());
    expect(debts, isEmpty);
  });

  testWidgets(
      '"Cambiar" reabre el picker y el título cae al fallback "Movimiento"',
      (tester) async {
    await tester.runAsync(() async {
      await clearTables();
      await seedAccount();
    });

    await pumpNewDebtForm(tester);
    await enterName(tester);

    nextSelection = movementSelection();
    await linkFromPicker(tester);
    expect(find.text('Sueldo'), findsOneWidget);
    expect(find.text('10 mar 2026 · Salario'), findsOneWidget);

    // Second pick: a movement with neither note nor category.
    nextSelection = movementSelection(
      transactionId: 't-otro',
      amountMinor: 90000000,
      note: null,
      categoryName: null,
    );
    await tester.tap(find.text('Cambiar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('pick-stub'));
    await tester.pumpAndSettle();

    expect(find.text('Movimiento'), findsOneWidget);
    expect(find.text('Sueldo'), findsNothing);
    // The subtitle is only the date when the category does not ride along.
    expect(find.text('10 mar 2026'), findsOneWidget);
    // The hero follows the new movement's amount.
    expect(find.text('900.000'), findsOneWidget);
  });

  testWidgets('cancelar desde "Cambiar" conserva el movimiento ya enlazado',
      (tester) async {
    await tester.runAsync(() async {
      await clearTables();
      await seedAccount();
    });

    await pumpNewDebtForm(tester);
    await enterName(tester);

    nextSelection = movementSelection();
    await linkFromPicker(tester);
    expect(find.text('Sueldo'), findsOneWidget);
    expect(find.text('750.000'), findsOneWidget);

    // "Cambiar" opens the picker again; backing out of it must leave the
    // current link untouched (only "×" removes it).
    nextSelection = null;
    await tester.tap(find.text('Cambiar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('pick-stub'));
    await tester.pumpAndSettle();

    expect(find.byType(DebtOpeningLinkedMovementBand), findsOneWidget);
    expect(find.byType(DebtLinkExistingButton), findsNothing);
    expect(find.text('Sueldo'), findsOneWidget);
    expect(find.text('750.000'), findsOneWidget);
    expect(heroField(tester).readOnly, isTrue);
  });

  testWidgets('"×" quita el enlace y devuelve el monto tecleado',
      (tester) async {
    await tester.runAsync(() async {
      await clearTables();
      await seedAccount();
    });

    await pumpNewDebtForm(tester);
    await enterAmount(tester, '500000');
    await enterName(tester);

    nextSelection = movementSelection();
    await linkFromPicker(tester);
    expect(find.text('750.000'), findsOneWidget);

    await tester.tap(find.byTooltip('Quitar enlace'));
    await tester.pump();

    expect(find.byType(DebtOpeningLinkedMovementBand), findsNothing);
    expect(find.byType(DebtLinkExistingButton), findsOneWidget);
    expect(find.text('500.000'), findsOneWidget);
    expect(find.text('750.000'), findsNothing);
    expect(heroField(tester).readOnly, isFalse);

    // With the typed figure back and no link, the CTA offers the ordinary
    // registro-inicial sheet again.
    await tester.tap(find.text('Crear deuda'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.byType(DebtInitialRegistroSheet), findsOneWidget);
  });

  testWidgets('editar una deuda no muestra ni la fila ni la banda',
      (tester) async {
    late final String debtId;
    await tester.runAsync(() async {
      await clearTables();
      final db = getIt<AppDatabase>();
      final now = DateTime.now();
      final debt = await db.into(db.debts).insertReturning(
            DebtsCompanion.insert(
              name: 'Crédito vehicular',
              direction: DebtDirection.iOwe,
              principalMinor: 500000,
              currency: 'COP',
              startDate: drift.Value(DateTime(now.year, now.month, now.day)),
            ),
          );
      debtId = debt.id;
    });

    await pumpEditDebtForm(tester, debtId);

    expect(find.byType(DebtLinkExistingButton), findsNothing);
    expect(find.byType(DebtOpeningLinkedMovementBand), findsNothing);
    expect(heroField(tester).readOnly, isFalse);
  });

  testWidgets(
      'fallo al enlazar: muestra un solo snackbar con debtOpeningLinkError y '
      'no persiste la deuda', (tester) async {
    late final Transaction claimed;
    await tester.runAsync(() async {
      await clearTables();
      final db = getIt<AppDatabase>();
      final account = await seedAccount();
      final otherDebt = await db.into(db.debts).insertReturning(
            DebtsCompanion.insert(
              name: 'Otra deuda',
              direction: DebtDirection.iOwe,
              principalMinor: 100000,
              currency: 'COP',
            ),
          );
      claimed = await seedMovement(
        account,
        note: 'Sueldo',
        debtId: otherDebt.id,
      );
    });

    await pumpNewDebtForm(tester);
    await enterName(tester);

    nextSelection = movementSelection(transactionId: claimed.id);
    await linkFromPicker(tester);

    await tester.tap(find.text('Crear deuda'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    final error = find.text(
      'No pudimos enlazar ese movimiento. Elige otro o intenta de nuevo.',
    );
    await pumpUntilFound(
      tester,
      () => error.evaluate().isNotEmpty,
      reason: 'the opening-link failure snackbar',
    );
    expect(error, findsOneWidget);

    late final List<Debt> debts;
    await tester.runAsync(() async => debts = await readDebts());
    expect(debts, hasLength(1));
    expect(debts.single.initialTransactionId, isNull);
  });
}

/// Stands in for `DebtOpeningLinkModePage`: it is pushed by the form and pops
/// with the selection the test configured (or `null` to emulate cancelling).
class OpeningMovementPickerStub extends StatelessWidget {
  const OpeningMovementPickerStub({required this.onPick, super.key});

  final DebtOpeningLinkSelection? Function() onPick;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () => Navigator.of(context).pop(onPick()),
          child: const Text('pick-stub'),
        ),
      ),
    );
  }
}
