import 'dart:async';

import 'package:billetudo/core/di/injection.dart';
import 'package:billetudo/core/error/result.dart';
import 'package:billetudo/core/l10n/gen/app_localizations.dart';
import 'package:billetudo/core/theme/app_colors.dart';
import 'package:billetudo/core/theme/app_theme.dart';
import 'package:billetudo/features/categories/domain/entities/category.dart';
import 'package:billetudo/features/scheduled_payments/domain/entities/scheduled_payment.dart';
import 'package:billetudo/features/scheduled_payments/domain/entities/scheduled_payment_draft.dart';
import 'package:billetudo/features/scheduled_payments/presentation/cubit/scheduled_payment_form_cubit.dart';
import 'package:billetudo/features/scheduled_payments/presentation/cubit/scheduled_payment_form_state.dart';
import 'package:billetudo/features/scheduled_payments/presentation/cubit/scheduled_payment_tag_picker_cubit.dart';
import 'package:billetudo/features/scheduled_payments/presentation/pages/scheduled_payment_form_page.dart';
import 'package:billetudo/features/scheduled_payments/presentation/widgets/scheduled_payment_mode_radio_card.dart';
import 'package:billetudo/features/transactions/presentation/cubit/category_quick_picker_cubit.dart';
import 'package:billetudo/features/transactions/presentation/cubit/category_quick_picker_state.dart';
import 'package:billetudo/features/transactions/presentation/widgets/numeric_keypad.dart';
import 'package:billetudo/features/transactions/presentation/widgets/transaction_header_button.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../support/fake_note_suggestions.dart';

class MockScheduledPaymentFormCubit extends MockCubit<ScheduledPaymentFormState>
    implements ScheduledPaymentFormCubit {}

class MockCategoryQuickPickerCubit extends MockCubit<CategoryQuickPickerState>
    implements CategoryQuickPickerCubit {}

class MockScheduledPaymentTagPickerCubit
    extends MockCubit<ScheduledPaymentTagPickerState>
    implements ScheduledPaymentTagPickerCubit {}

final DateTime _instant = DateTime(2026, 7, 15);

Category _buildCategory({
  String id = 'cat-1',
  String name = 'Comida',
  CategoryKind kind = CategoryKind.expense,
}) =>
    Category(
      id: id,
      name: name,
      kind: kind,
      sortOrder: 0,
      createdAt: _instant,
      updatedAt: _instant.millisecondsSinceEpoch,
    );

void main() {
  late MockScheduledPaymentFormCubit cubit;
  late MockCategoryQuickPickerCubit categoryQuickPickerCubit;
  late MockScheduledPaymentTagPickerCubit tagPickerCubit;

  setUpAll(() {
    registerFallbackValue(CategoryKind.expense);
  });

  setUp(() {
    cubit = MockScheduledPaymentFormCubit();

    // Both `CategoryQuickPicker` and `ScheduledPaymentTagsField` resolve
    // their own cubit through `getIt` and start loading as soon as they
    // build (see their doc comments), so the container needs them
    // registered for the form to render at all — same pattern as
    // `transaction_form_page_test.dart`.
    categoryQuickPickerCubit = MockCategoryQuickPickerCubit();
    when(
      () => categoryQuickPickerCubit.start(
        kind: any(named: 'kind'),
        selectedId: any(named: 'selectedId'),
        accountId: any(named: 'accountId'),
      ),
    ).thenAnswer((_) async {});
    when(() => categoryQuickPickerCubit.setAccount(any()))
        .thenAnswer((_) async {});
    when(() => categoryQuickPickerCubit.state).thenReturn(
      const CategoryQuickPickerState(status: CategoryQuickPickerStatus.ready),
    );

    tagPickerCubit = MockScheduledPaymentTagPickerCubit();
    when(() => tagPickerCubit.start(any())).thenAnswer((_) async {});
    when(() => tagPickerCubit.state)
        .thenReturn(ScheduledPaymentTagPickerState());

    getIt
      ..registerFactory<CategoryQuickPickerCubit>(
          () => categoryQuickPickerCubit)
      ..registerFactory<ScheduledPaymentTagPickerCubit>(() => tagPickerCubit);
    registerFakeNoteSuggestions();
  });

  tearDown(getIt.reset);

  Future<void> pumpForm(
    WidgetTester tester,
    ScheduledPaymentFormState state, {
    Brightness brightness = Brightness.light,
  }) async {
    // The form is a long ListView (type/account/category/amount/frequency/
    // mode/note/tags/delete link); a tall viewport keeps everything on
    // screen without needing per-test scrolling.
    tester.view.physicalSize = const Size(1170, 4000);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    when(() => cubit.state).thenReturn(state);
    when(() => cubit.stream)
        .thenAnswer((_) => const Stream<ScheduledPaymentFormState>.empty());
    await tester.pumpWidget(
      MaterialApp(
        theme:
            brightness == Brightness.dark ? AppTheme.dark() : AppTheme.light(),
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: BlocProvider<ScheduledPaymentFormCubit>.value(
          value: cubit,
          child: const ScheduledPaymentFormPage(),
        ),
      ),
    );
  }

  testWidgets('smoke: crear plantilla renderiza sin crashear, título "Nuevo"',
      (tester) async {
    await pumpForm(
      tester,
      ScheduledPaymentFormState(status: ScheduledPaymentFormStatus.ready),
    );

    expect(find.text('Nuevo pago programado'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('smoke: editar plantilla muestra el Delete Link', (tester) async {
    await pumpForm(
      tester,
      ScheduledPaymentFormState(
        status: ScheduledPaymentFormStatus.ready,
        id: 'sp-1',
        accountId: 'acc-1',
        accountName: 'Bancolombia',
      ),
    );

    expect(find.text('Editar pago programado'), findsOneWidget);
    expect(find.text('Eliminar pago programado'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('crear plantilla NO muestra el Delete Link (nada que borrar aún)',
      (tester) async {
    await pumpForm(
      tester,
      ScheduledPaymentFormState(status: ScheduledPaymentFormStatus.ready),
    );

    expect(find.text('Eliminar pago programado'), findsNothing);
  });

  testWidgets(
      'cambiar de modo automático a manual llama requiresConfirmationChanged(true)',
      (tester) async {
    await pumpForm(
      tester,
      ScheduledPaymentFormState(status: ScheduledPaymentFormStatus.ready),
    );

    // Both radio cards are always visible; automatic starts selected.
    expect(find.byType(ScheduledPaymentModeRadioCard), findsNWidgets(2));

    await tester.tap(find.text('Manual'));
    await tester.pump();

    verify(() => cubit.requiresConfirmationChanged(true)).called(1);
  });

  testWidgets(
      'cambiar de modo manual a automático llama requiresConfirmationChanged(false)',
      (tester) async {
    await pumpForm(
      tester,
      ScheduledPaymentFormState(
        status: ScheduledPaymentFormStatus.ready,
        requiresConfirmation: true,
      ),
    );

    await tester.tap(find.text('Automático'));
    await tester.pump();

    verify(() => cubit.requiresConfirmationChanged(false)).called(1);
  });

  testWidgets(
      'el disclosure de `once` renombra el campo de fecha y esconde Termina',
      (tester) async {
    await pumpForm(
      tester,
      ScheduledPaymentFormState(
        status: ScheduledPaymentFormStatus.ready,
        frequency: ScheduledPaymentFrequency.once,
      ),
    );

    expect(find.text('Fecha del pago'), findsOneWidget);
    expect(find.text('Primer pago'), findsNothing);
    expect(find.text('Termina'), findsNothing);
  });

  testWidgets('una frecuencia repetible usa "Primer pago" y "Termina"',
      (tester) async {
    await pumpForm(
      tester,
      ScheduledPaymentFormState(status: ScheduledPaymentFormStatus.ready),
    );

    expect(find.text('Primer pago'), findsOneWidget);
    expect(find.text('Fecha del pago'), findsNothing);
    expect(find.text('Termina'), findsOneWidget);
    expect(find.text('Para siempre'), findsOneWidget);
  });

  testWidgets('las tarjetas de modo van bajo el label "Al llegar la fecha"',
      (tester) async {
    await pumpForm(
      tester,
      ScheduledPaymentFormState(status: ScheduledPaymentFormStatus.ready),
    );

    expect(find.text('Al llegar la fecha'), findsOneWidget);
    expect(find.text('Se registra solo al llegar la fecha'), findsOneWidget);
    expect(
      find.text('Por ahora deberás confirmarlo tú mismo'),
      findsOneWidget,
    );
  });

  testWidgets('el chip de añadir etiqueta dice "Etiqueta", no "Nueva"',
      (tester) async {
    await pumpForm(
      tester,
      ScheduledPaymentFormState(status: ScheduledPaymentFormStatus.ready),
    );

    expect(find.text('Etiqueta'), findsOneWidget);
    expect(find.text('Nueva'), findsNothing);
  });

  testWidgets('una transferencia oculta la sección de Etiquetas (criterio 16)',
      (tester) async {
    await pumpForm(
      tester,
      ScheduledPaymentFormState(
        status: ScheduledPaymentFormStatus.ready,
        type: ScheduledPaymentType.transfer,
      ),
    );

    expect(find.text('Etiquetas'), findsNothing);
  });

  testWidgets('un gasto (no transferencia) SÍ muestra la sección de Etiquetas',
      (tester) async {
    await pumpForm(
      tester,
      ScheduledPaymentFormState(status: ScheduledPaymentFormStatus.ready),
    );

    expect(find.text('Etiquetas'), findsOneWidget);
  });

  testWidgets(
      'tema oscuro: el botón check del header resuelve AppColors.dark, no los de light',
      (tester) async {
    await pumpForm(
      tester,
      ScheduledPaymentFormState(status: ScheduledPaymentFormStatus.ready),
      brightness: Brightness.dark,
    );

    // `J0DSIm`: the ✕ is a bare icon here (unlike the detail's header), so
    // the only circled header button of this screen is the save check.
    final buttons = tester.widgetList<TransactionHeaderButton>(
      find.byType(TransactionHeaderButton),
    );
    expect(buttons, hasLength(1));

    final cancelButton = tester.widget<IconButton>(
      find.widgetWithIcon(IconButton, LucideIcons.x),
    );
    expect(cancelButton.color, AppColors.dark.textPrimary);
    expect(cancelButton.color, isNot(AppColors.light.textPrimary));

    final saveButton =
        buttons.firstWhere((button) => button.tooltip == 'Guardar');
    expect(saveButton.background, AppColors.dark.primary);
    expect(saveButton.background, isNot(AppColors.light.primary));
    expect(saveButton.foreground, AppColors.dark.onPrimary);
  });

  group('feedback de validación visible al Guardar', () {
    testWidgets('cuenta vacía muestra el error de cuenta', (tester) async {
      await pumpForm(
        tester,
        ScheduledPaymentFormState(
          status: ScheduledPaymentFormStatus.ready,
          failure: const ValidationFailure(
            'account required',
            field: ScheduledPaymentDraft.fieldAccountId,
          ),
        ),
      );

      expect(find.text('Elige una cuenta.'), findsOneWidget);
    });

    testWidgets('monto en cero muestra el error de monto', (tester) async {
      await pumpForm(
        tester,
        ScheduledPaymentFormState(
          status: ScheduledPaymentFormStatus.ready,
          accountId: 'acc-1',
          accountName: 'Bancolombia',
          failure: const ValidationFailure(
            'amount must be positive',
            field: ScheduledPaymentDraft.fieldAmountMinor,
          ),
        ),
      );

      expect(find.text('Ingresa un monto mayor a cero.'), findsOneWidget);
    });

    testWidgets('gasto sin categoría muestra el error de categoría',
        (tester) async {
      await pumpForm(
        tester,
        ScheduledPaymentFormState(
          status: ScheduledPaymentFormStatus.ready,
          accountId: 'acc-1',
          accountName: 'Bancolombia',
          failure: const ValidationFailure(
            'category required',
            field: ScheduledPaymentDraft.fieldCategoryId,
          ),
        ),
      );

      expect(find.text('Elige una categoría.'), findsOneWidget);
    });

    testWidgets('transferencia sin destino muestra el error de destino',
        (tester) async {
      await pumpForm(
        tester,
        ScheduledPaymentFormState(
          status: ScheduledPaymentFormStatus.ready,
          type: ScheduledPaymentType.transfer,
          accountId: 'acc-1',
          accountName: 'Bancolombia',
          failure: const ValidationFailure(
            'destination required',
            field: ScheduledPaymentDraft.fieldTransferAccountId,
          ),
        ),
      );

      expect(find.text('Elige la cuenta de destino.'), findsOneWidget);
    });

    testWidgets(
        'fin de recurrencia antes del primer pago muestra el error de fecha',
        (tester) async {
      await pumpForm(
        tester,
        ScheduledPaymentFormState(
          status: ScheduledPaymentFormStatus.ready,
          accountId: 'acc-1',
          accountName: 'Bancolombia',
          categoryId: 'cat-1',
          categoryName: 'Comida',
          nextDate: _instant,
          endDate: _instant.subtract(const Duration(days: 1)),
          failure: const ValidationFailure(
            'end date cannot be before next date',
            field: ScheduledPaymentDraft.fieldEndDate,
          ),
        ),
      );

      expect(
        find.text('Elige una fecha de fin posterior al inicio.'),
        findsOneWidget,
      );
    });
  });

  group('quick picker filtrado por cuenta (HU quick-picker-most-used)', () {
    testWidgets('el accountId del estado se propaga al arrancar el picker',
        (tester) async {
      await pumpForm(
        tester,
        ScheduledPaymentFormState(
          status: ScheduledPaymentFormStatus.ready,
          accountId: 'acc-1',
          accountName: 'Bancolombia',
        ),
      );

      verify(
        () => categoryQuickPickerCubit.start(
          kind: CategoryKind.expense,
          selectedId: null,
          accountId: 'acc-1',
        ),
      ).called(1);
    });

    testWidgets(
        'cambiar de cuenta en el formulario le propaga el nuevo accountId '
        'al picker sin perder la categoría elegida en el widget',
        (tester) async {
      tester.view.physicalSize = const Size(1170, 4000);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final initial = ScheduledPaymentFormState(
        status: ScheduledPaymentFormStatus.ready,
        accountId: 'acc-1',
        accountName: 'Bancolombia',
        categoryId: 'cat-1',
      );
      final afterAccountSwitch = initial.copyWith(
        accountId: 'acc-2',
        accountName: 'Nequi',
      );
      when(() => cubit.state).thenReturn(initial);
      when(() => cubit.stream).thenAnswer(
        (_) => Stream<ScheduledPaymentFormState>.fromIterable(
          [afterAccountSwitch],
        ),
      );
      when(() => categoryQuickPickerCubit.state).thenReturn(
        CategoryQuickPickerState(
          status: CategoryQuickPickerStatus.ready,
          mostUsed: [_buildCategory()],
          selected: _buildCategory(),
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: BlocProvider<ScheduledPaymentFormCubit>.value(
            value: cubit,
            child: const ScheduledPaymentFormPage(),
          ),
        ),
      );
      when(() => cubit.state).thenReturn(afterAccountSwitch);
      await tester.pump();

      verify(() => categoryQuickPickerCubit.setAccount('acc-2')).called(1);
      // The chip for the already-selected category ("Comida") is still
      // shown — the account switch never cleared it.
      expect(find.text('Comida'), findsOneWidget);
    });
  });

  group('HU-03: cuota de deuda (fixes 4a/4b)', () {
    testWidgets(
        '4a-ii: el error de cuota mayor al saldo se muestra en la zona de monto',
        (tester) async {
      await pumpForm(
        tester,
        ScheduledPaymentFormState(
          status: ScheduledPaymentFormStatus.ready,
          accountId: 'acc-1',
          accountName: 'Bancolombia',
          categoryId: 'cat-1',
          categoryKind: CategoryKind.expense,
          categoryName: 'Cuota',
          amountText: '600.000',
          debtId: 'd1',
          debtName: 'Crédito vehicular',
          debtIsIOwe: true,
          debtOutstandingMinor: 5000000,
          failure: const ValidationFailure(
            'the cuota cannot exceed the debt balance',
            field: ScheduledPaymentFormCubit.fieldAmountExceedsDebt,
          ),
        ),
      );

      expect(
        find.text('La cuota no puede superar el saldo de la deuda.'),
        findsOneWidget,
      );
    });

    testWidgets('4b: al emitir saved el formulario se cierra (pop)',
        (tester) async {
      // A cuota save must give feedback: the reported bug was a successful save
      // that left the screen open. Here the form is pushed on top of a first
      // route, the cubit emits `saved`, and the form must pop back.
      final controller =
          StreamController<ScheduledPaymentFormState>.broadcast();
      addTearDown(controller.close);
      final ready = ScheduledPaymentFormState(
        status: ScheduledPaymentFormStatus.ready,
        accountId: 'acc-1',
        debtId: 'd1',
      );
      when(() => cubit.state).thenReturn(ready);
      when(() => cubit.stream).thenAnswer((_) => controller.stream);

      final navKey = GlobalKey<NavigatorState>();
      await tester.pumpWidget(
        MaterialApp(
          navigatorKey: navKey,
          theme: AppTheme.light(),
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => navKey.currentState!.push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        BlocProvider<ScheduledPaymentFormCubit>.value(
                      value: cubit,
                      child: const ScheduledPaymentFormPage(),
                    ),
                  ),
                ),
                child: const Text('abrir'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('abrir'));
      await tester.pumpAndSettle();
      // The form is on screen (its header title renders).
      expect(find.text('Configurar cuota'), findsOneWidget);

      // The save succeeds: `saved` arrives and the listener pops the form.
      when(() => cubit.state).thenReturn(
        ScheduledPaymentFormState(
          status: ScheduledPaymentFormStatus.saved,
          accountId: 'acc-1',
          debtId: 'd1',
        ),
      );
      controller.add(
        ScheduledPaymentFormState(
          status: ScheduledPaymentFormStatus.saved,
          accountId: 'acc-1',
          debtId: 'd1',
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Configurar cuota'), findsNothing);
      expect(find.text('abrir'), findsOneWidget);
    });
  });

  group('guardar falla sin ValidationFailure (bugfix)', () {
    // Reported bug: submitting an edit whose template was tombstoned from
    // another screen (e.g. deleted while viewed from Presupuestos) returned a
    // `NotFoundFailure`, which had no `field` to highlight, so "Guardar" just
    // silently re-enabled with no explanation. The fix surfaces a snackbar and
    // leaves the form for the list, since there is nothing left to save.
    testWidgets(
        'NotFoundFailure muestra un snackbar y navega a la lista de pagos '
        'programados', (tester) async {
      final controller =
          StreamController<ScheduledPaymentFormState>.broadcast();
      addTearDown(controller.close);
      final ready = ScheduledPaymentFormState(
        status: ScheduledPaymentFormStatus.ready,
        id: 'sp-1',
        accountId: 'acc-1',
      );
      when(() => cubit.state).thenReturn(ready);
      when(() => cubit.stream).thenAnswer((_) => controller.stream);

      final router = GoRouter(
        initialLocation: '/pagos-programados/sp-1/editar',
        routes: [
          GoRoute(
            path: '/pagos-programados',
            builder: (context, state) =>
                const Scaffold(body: Text('Lista de pagos programados')),
          ),
          GoRoute(
            path: '/pagos-programados/:id/editar',
            builder: (context, state) =>
                BlocProvider<ScheduledPaymentFormCubit>.value(
              value: cubit,
              child: const ScheduledPaymentFormPage(),
            ),
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp.router(
          theme: AppTheme.light(),
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      );
      await tester.pumpAndSettle();

      final failed = ready.copyWith(
        status: ScheduledPaymentFormStatus.saving,
      );
      when(() => cubit.state).thenReturn(failed);
      controller.add(failed);
      await tester.pump();

      final withFailure = ready.copyWith(
        status: ScheduledPaymentFormStatus.ready,
        failure: const NotFoundFailure('template not found'),
      );
      when(() => cubit.state).thenReturn(withFailure);
      controller.add(withFailure);
      await tester.pump();

      expect(
        find.text(
          'Este pago programado ya no existe. Es posible que lo hayas '
          'eliminado.',
        ),
        findsOneWidget,
      );

      await tester.pumpAndSettle();
      expect(find.text('Lista de pagos programados'), findsOneWidget);
    });
  });

  testWidgets(
      'el check del header liquida la operación pendiente antes de submit (#44)',
      (tester) async {
    when(() => cubit.submit()).thenAnswer((_) async {});
    await pumpForm(
      tester,
      ScheduledPaymentFormState(
        status: ScheduledPaymentFormStatus.ready,
        accountId: 'acc-1',
        accountName: 'Bancolombia',
        currency: 'COP',
      ),
    );

    await tester.tap(find.byTooltip('Editar monto'));
    await tester.pumpAndSettle();

    Future<void> tapDigit(int digit) async {
      await tester.tap(
        find.descendant(
          of: find.byType(NumericKeypad),
          matching: find.text('$digit'),
        ),
      );
      await tester.pump();
    }

    await tapDigit(1);
    for (var i = 0; i < 6; i++) {
      await tapDigit(0);
    }
    await tester.tap(
      find.descendant(
        of: find.byType(NumericKeypad),
        matching: find.byIcon(LucideIcons.plus),
      ),
    );
    await tester.pump();
    await tapDigit(3);
    for (var i = 0; i < 5; i++) {
      await tapDigit(0);
    }

    await tester.tap(find.byTooltip('Guardar'));
    await tester.pump();

    verify(() => cubit.amountChanged(130000000)).called(1);
    verify(() => cubit.submit()).called(1);
  });
}
