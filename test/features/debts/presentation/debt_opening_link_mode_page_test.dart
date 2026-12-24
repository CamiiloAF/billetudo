import 'dart:async';

import 'package:billetudo/core/l10n/gen/app_localizations.dart';
import 'package:billetudo/core/theme/app_theme.dart';
import 'package:billetudo/features/debts/domain/entities/debt.dart';
import 'package:billetudo/features/debts/presentation/cubit/debt_opening_link_draft.dart';
import 'package:billetudo/features/debts/presentation/cubit/debt_opening_link_selection.dart';
import 'package:billetudo/features/debts/presentation/pages/debt_opening_link_mode_page.dart';
import 'package:billetudo/features/transactions/domain/entities/transaction.dart';
import 'package:billetudo/features/transactions/domain/entities/transaction_filter.dart';
import 'package:billetudo/features/transactions/domain/entities/transaction_with_details.dart';
import 'package:billetudo/features/transactions/presentation/cubit/transactions_list_cubit.dart';
import 'package:billetudo/features/transactions/presentation/cubit/transactions_list_state.dart';
import 'package:billetudo/features/transactions/presentation/pages/transactions_page.dart';
import 'package:billetudo/features/transactions/presentation/widgets/transaction_row.dart';
import 'package:billetudo/features/transactions/presentation/widgets/transactions_link_mode.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mocktail/mocktail.dart';

import '../../transactions/transaction_fixtures.dart';

class MockTransactionsListCubit extends MockCubit<TransactionsListState>
    implements TransactionsListCubit {}

/// Counts pops so the "single pop" guard can be asserted: a double tap on a
/// row must resolve the picker exactly once.
class RecordingNavigatorObserver extends NavigatorObserver {
  int popCount = 0;

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    popCount++;
    super.didPop(route, previousRoute);
  }
}

void main() {
  late MockTransactionsListCubit listCubit;

  DebtOpeningLinkDraft draftFor(String debtName) => DebtOpeningLinkDraft(
        debtName: debtName,
        direction: DebtDirection.iOwe,
        currency: 'COP',
        startDate: DateTime(2026, 3, 10),
      );

  final draft = draftFor('Crédito vehicular');

  TransactionWithDetails item({
    required String id,
    TransactionType type = TransactionType.income,
    String currency = 'COP',
    DateTime? date,
    String? debtId,
    String? goalId,
    String note = 'Movimiento',
    String? categoryName,
  }) =>
      TransactionWithDetails(
        transaction: buildTransaction(
          id: id,
          type: type,
          currency: currency,
          date: date,
          debtId: debtId,
          goalId: goalId,
          note: note,
        ),
        accountName: 'Bancolombia',
        categoryName: categoryName,
      );

  setUp(() {
    listCubit = MockTransactionsListCubit();
  });

  Future<void> openPicker(
    WidgetTester tester, {
    List<TransactionWithDetails> items = const [],
    ValueChanged<DebtOpeningLinkSelection?>? onResult,
    NavigatorObserver? observer,
    DebtOpeningLinkDraft? draftOverride,
  }) async {
    when(() => listCubit.state).thenReturn(
      TransactionsListState(
        status: TransactionsListStatus.ready,
        filter: TransactionFilter(),
        items: items,
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        navigatorObservers: [if (observer != null) observer],
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () {
                  unawaited(
                    Navigator.of(context)
                        .push<DebtOpeningLinkSelection>(
                          MaterialPageRoute(
                            builder: (_) =>
                                BlocProvider<TransactionsListCubit>.value(
                              value: listCubit,
                              child: DebtOpeningLinkModePage(
                                draft: draftOverride ?? draft,
                              ),
                            ),
                          ),
                        )
                        .then((value) => onResult?.call(value)),
                  );
                },
                child: const Text('abrir'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();
  }

  testWidgets('muestra el banner del registro inicial y oculta el FAB', (
    tester,
  ) async {
    await openPicker(tester);

    expect(
      find.text('Enlazar el registro inicial de Crédito vehicular'),
      findsOneWidget,
    );
    expect(
      find.text(
        'Elige el movimiento que ya registraste: será el registro inicial '
        'de esta deuda, por su monto, sin crear un movimiento nuevo.',
      ),
      findsOneWidget,
    );
    expect(find.byType(TransactionsLinkBanner), findsOneWidget);
    expect(find.byIcon(LucideIcons.plus), findsNothing);
  });

  // The picker opens before the (optional) name field, so the banner must not
  // render the "de " template with a dangling article when the debt is unnamed.
  testWidgets('sin nombre de deuda el banner usa la variante sin nombre', (
    tester,
  ) async {
    await openPicker(
      tester,
      draftOverride: draftFor('   '),
    );

    expect(find.text('Enlazar el registro inicial'), findsOneWidget);
    expect(
      find.textContaining('Enlazar el registro inicial de'),
      findsNothing,
    );
  });

  testWidgets('sin movimientos elegibles muestra el empty state del selector', (
    tester,
  ) async {
    await openPicker(
      tester,
      // Un gasto no es el desembolso de "Yo debo": queda filtrado fuera.
      items: [
        item(
          id: 'wrong-type',
          type: TransactionType.expense,
          date: DateTime(2026, 4, 1),
          note: 'Gasto',
        ),
      ],
    );

    expect(
      find.text('No hay movimientos que puedas enlazar todavía'),
      findsOneWidget,
    );
  });

  testWidgets(
    'solo ofrece el desembolso de la dirección, en la moneda y desde el día '
    'de inicio, sin movimientos ya enlazados',
    (tester) async {
      await openPicker(
        tester,
        items: [
          // Elegible: ingreso (desembolso de "Yo debo"), COP, mismo día.
          item(
            id: 'ok',
            date: DateTime(2026, 3, 10, 23, 59),
            note: 'Elegible',
          ),
          // Tipo equivocado: un gasto no es el desembolso de "Yo debo".
          item(
            id: 'wrong-type',
            type: TransactionType.expense,
            date: DateTime(2026, 4, 1),
            note: 'Gasto',
          ),
          // Moneda equivocada: el monto sería el de otra moneda.
          item(
            id: 'wrong-currency',
            currency: 'USD',
            date: DateTime(2026, 4, 1),
            note: 'Dólares',
          ),
          // Anterior al día de inicio de la deuda.
          item(
            id: 'too-old',
            date: DateTime(2026, 3, 9),
            note: 'Viejo',
          ),
          // Ya atribuido a otra deuda.
          item(
            id: 'already-debt',
            date: DateTime(2026, 4, 1),
            debtId: 'otra-deuda',
            note: 'Otra deuda',
          ),
          // Ya atribuido a una meta.
          item(
            id: 'already-goal',
            date: DateTime(2026, 4, 1),
            goalId: 'una-meta',
            note: 'Una meta',
          ),
        ],
      );

      expect(find.byType(TransactionRow), findsOneWidget);
      expect(find.text('Elegible'), findsOneWidget);
    },
  );

  testWidgets('tocar una fila resuelve el selector con la selección', (
    tester,
  ) async {
    DebtOpeningLinkSelection? result;
    await openPicker(
      tester,
      items: [
        item(
          id: 'ok',
          date: DateTime(2026, 3, 10, 23, 59),
          note: 'Elegible',
          categoryName: 'Salario',
        ),
      ],
      onResult: (value) => result = value,
    );

    await tester.tap(find.byType(TransactionRow));
    await tester.pumpAndSettle();

    expect(
      result,
      DebtOpeningLinkSelection(
        transactionId: 'ok',
        amountMinor: 10000,
        date: DateTime(2026, 3, 10, 23, 59),
        note: 'Elegible',
        categoryName: 'Salario',
      ),
    );
  });

  // The list can change under the tap (the movement was deleted or synced
  // away). The page must not link a movement that no longer exists: it keeps
  // the user on the picker and says so, instead of popping with a stale
  // selection the form would then fail to create.
  testWidgets('un movimiento que ya no está en la lista no resuelve y avisa', (
    tester,
  ) async {
    DebtOpeningLinkSelection? result;
    await openPicker(
      tester,
      items: [
        item(
          id: 'ok',
          date: DateTime(2026, 3, 10, 23, 59),
          note: 'Elegible',
        ),
      ],
      onResult: (value) => result = value,
    );

    final page = tester.widget<TransactionsPage>(
      find.byType(TransactionsPage),
    );
    await page.linkMode!.onLinkTransaction('desaparecido');
    await tester.pump();

    expect(
      find.text(
        'No pudimos enlazar ese movimiento. Elige otro o intenta de nuevo.',
      ),
      findsOneWidget,
    );
    expect(result, isNull, reason: 'no se resuelve con una selección vieja');
    expect(
      find.byType(DebtOpeningLinkModePage),
      findsOneWidget,
      reason: 'el usuario sigue en el selector',
    );
  });

  testWidgets('un doble toque resuelve el selector una sola vez', (
    tester,
  ) async {
    final observer = RecordingNavigatorObserver();
    DebtOpeningLinkSelection? result;
    await openPicker(
      tester,
      items: [
        item(
          id: 'ok',
          date: DateTime(2026, 3, 10, 23, 59),
          note: 'Elegible',
        ),
      ],
      onResult: (value) => result = value,
      observer: observer,
    );

    final row = find.byType(TransactionRow);
    await tester.tap(row);
    // The first tap already popped the route; the second one still reaches the
    // (exiting) row on purpose to prove the guard, not the navigation, is what
    // prevents a second pop.
    await tester.tap(row, warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(observer.popCount, 1);
    expect(result?.transactionId, 'ok');
  });

  testWidgets('cancelar (back del header) resuelve sin selección', (
    tester,
  ) async {
    var returned = false;
    DebtOpeningLinkSelection? result;
    await openPicker(
      tester,
      onResult: (value) {
        returned = true;
        result = value;
      },
    );

    await tester.tap(find.byIcon(LucideIcons.arrowLeft));
    await tester.pumpAndSettle();

    expect(returned, isTrue);
    expect(result, isNull);
    expect(find.byType(DebtOpeningLinkModePage), findsNothing);
  });
}
