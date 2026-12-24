import 'package:billetudo/core/di/injection.dart';
import 'package:billetudo/core/error/result.dart';
import 'package:billetudo/features/transactions/domain/entities/tag.dart';
import 'package:billetudo/features/transactions/domain/entities/transaction.dart';
import 'package:billetudo/features/transactions/domain/entities/transaction_filter.dart';
import 'package:billetudo/features/transactions/domain/entities/transaction_with_details.dart';
import 'package:billetudo/features/transactions/presentation/cubit/transactions_list_cubit.dart';
import 'package:billetudo/features/transactions/presentation/cubit/transactions_list_state.dart';
import 'package:billetudo/features/transactions/presentation/cubit/unified_filters_cubit.dart';
import 'package:billetudo/features/transactions/presentation/pages/transactions_page.dart';
import 'package:billetudo/features/transactions/presentation/widgets/transaction_row.dart';
import 'package:billetudo/features/transactions/presentation/widgets/transactions_link_mode.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mocktail/mocktail.dart';

import '../../../categories/presentation/widgets/pump_widget.dart';
import '../../transaction_fixtures.dart';
import '../usecase_mocks.dart';

class MockTransactionsListCubit extends MockCubit<TransactionsListState>
    implements TransactionsListCubit {}

void main() {
  late MockTransactionsListCubit listCubit;

  setUpAll(() => registerFallbackValue(TransactionFilter()));

  setUp(() => listCubit = MockTransactionsListCubit());

  Future<void> pump(
    WidgetTester tester, {
    required TransactionsLinkMode? linkMode,
    List<TransactionWithDetails> items = const [],
  }) async {
    when(() => listCubit.state).thenReturn(
      TransactionsListState(
        status: TransactionsListStatus.ready,
        filter: TransactionFilter(),
        items: items,
      ),
    );
    await tester.pumpAppWidget(
      BlocProvider<TransactionsListCubit>.value(
        value: listCubit,
        child: TransactionsPage(
          onAddTransaction: (_) {},
          onOpenTransaction: (_) async => null,
          linkMode: linkMode,
        ),
      ),
    );
  }

  testWidgets('modo enlazar muestra el banner y oculta el FAB', (tester) async {
    await pump(
      tester,
      linkMode: TransactionsLinkMode(
        bannerTitle: 'Enlazar a Crédito vehicular · Yo debo',
        bannerBody: 'body',
        onCancel: () {},
        onLinkTransaction: (_) async {},
        requiredType: TransactionType.expense,
        notBefore: DateTime(2000),
      ),
    );

    expect(
      find.text('Enlazar a Crédito vehicular · Yo debo'),
      findsOneWidget,
    );
    expect(find.byIcon(LucideIcons.plus), findsNothing);
  });

  testWidgets('el back del header cancela el modo enlazar', (tester) async {
    var cancelled = false;
    await pump(
      tester,
      linkMode: TransactionsLinkMode(
        bannerTitle: 'Enlazar a Crédito vehicular · Yo debo',
        bannerBody: 'body',
        onCancel: () => cancelled = true,
        onLinkTransaction: (_) async {},
        requiredType: TransactionType.expense,
        notBefore: DateTime(2000),
      ),
    );

    // The banner no longer carries an "x"; the only exit is the header back
    // button (item add-on 3), which must still cancel link mode. Scoped to
    // the banner itself: issue #7's "Limpiar" account chip legitimately adds
    // its own `x` icon elsewhere in the page.
    expect(
      find.descendant(
        of: find.byType(TransactionsLinkBanner),
        matching: find.byIcon(LucideIcons.x),
      ),
      findsNothing,
    );
    await tester.tap(find.byIcon(LucideIcons.arrowLeft));
    expect(cancelled, isTrue);
  });

  testWidgets('sin modo enlazar el FAB está presente', (tester) async {
    await pump(tester, linkMode: null);
    expect(find.byIcon(LucideIcons.plus), findsOneWidget);
  });

  // The opening-record picker can leave the list empty by its own filters
  // (e.g. no movement is the debt's disbursement yet). It passes a link-mode
  // empty message so the user reads why, instead of "no movements recorded
  // yet" over a list they know is not empty.
  testWidgets('modo enlazar sin movimientos elegibles usa su emptyMessage', (
    tester,
  ) async {
    await pump(
      tester,
      items: [
        TransactionWithDetails(
          transaction: buildTransaction(
            id: 'wrong-type',
            type: TransactionType.income,
            date: DateTime(2026, 4, 1),
            currency: 'COP',
          ),
          accountName: 'Bancolombia',
        ),
      ],
      linkMode: TransactionsLinkMode(
        bannerTitle: 'Enlazar el registro inicial',
        bannerBody: 'body',
        emptyMessage: 'No hay movimientos que puedas enlazar todavía',
        onCancel: () {},
        onLinkTransaction: (_) async {},
        requiredType: TransactionType.expense,
        notBefore: DateTime(2000),
      ),
    );

    expect(
      find.text('No hay movimientos que puedas enlazar todavía'),
      findsOneWidget,
    );
    // The list's own empty state stays as the fallback.
    expect(find.text('Todavía no hay movimientos registrados.'), findsNothing);
  });

  testWidgets('sin emptyMessage el modo enlazar conserva el empty state actual',
      (tester) async {
    await pump(
      tester,
      linkMode: TransactionsLinkMode(
        bannerTitle: 'Enlazar el registro inicial',
        bannerBody: 'body',
        onCancel: () {},
        onLinkTransaction: (_) async {},
      ),
    );

    expect(
        find.text('Todavía no hay movimientos registrados.'), findsOneWidget);
  });

  group('modo enlazar filtra por tipo y fecha (3a/3b)', () {
    final debtCreatedAt = DateTime(2026, 3, 10);

    TransactionWithDetails item({
      required String id,
      required TransactionType type,
      required DateTime date,
      String currency = 'COP',
      String? debtId,
    }) =>
        TransactionWithDetails(
          transaction: buildTransaction(
            id: id,
            type: type,
            date: date,
            currency: currency,
            debtId: debtId,
          ),
          accountName: 'Bancolombia',
        );

    Future<void> pumpWithItems(
      WidgetTester tester, {
      required List<TransactionWithDetails> items,
      required TransactionType requiredType,
      String? requiredCurrency,
    }) async {
      when(() => listCubit.state).thenReturn(
        TransactionsListState(
          status: TransactionsListStatus.ready,
          filter: TransactionFilter(),
          items: items,
        ),
      );
      await tester.pumpAppWidget(
        BlocProvider<TransactionsListCubit>.value(
          value: listCubit,
          child: TransactionsPage(
            onAddTransaction: (_) {},
            onOpenTransaction: (_) async => null,
            linkMode: TransactionsLinkMode(
              bannerTitle: 'Enlazar a Crédito · Yo debo',
              bannerBody: 'body',
              onCancel: () {},
              onLinkTransaction: (_) async {},
              requiredType: requiredType,
              notBefore: debtCreatedAt,
              requiredCurrency: requiredCurrency,
            ),
          ),
        ),
      );
    }

    testWidgets('Yo debo: solo gastos en o después de la creación', (
      tester,
    ) async {
      await pumpWithItems(
        tester,
        requiredType: TransactionType.expense,
        items: [
          // Visible: gasto posterior a la creación.
          item(
            id: 'ok',
            type: TransactionType.expense,
            date: DateTime(2026, 4, 1),
          ),
          // Oculto: es un ingreso (tipo equivocado).
          item(
            id: 'wrong-type',
            type: TransactionType.income,
            date: DateTime(2026, 4, 1),
          ),
          // Oculto: gasto pero anterior a la creación de la deuda.
          item(
            id: 'too-old',
            type: TransactionType.expense,
            date: DateTime(2026, 3, 9),
          ),
        ],
      );

      expect(find.byType(TransactionRow), findsOneWidget);
    });

    testWidgets('un gasto del mismo día que la creación sí es enlazable', (
      tester,
    ) async {
      await pumpWithItems(
        tester,
        requiredType: TransactionType.expense,
        items: [
          item(
            id: 'same-day',
            type: TransactionType.expense,
            date: DateTime(2026, 3, 10, 23, 59),
          ),
        ],
      );

      expect(find.byType(TransactionRow), findsOneWidget);
    });

    testWidgets('requiredCurrency deja solo los movimientos de esa moneda', (
      tester,
    ) async {
      await pumpWithItems(
        tester,
        requiredType: TransactionType.expense,
        requiredCurrency: 'COP',
        items: [
          // Visible: gasto en la moneda de la deuda.
          item(
            id: 'cop',
            type: TransactionType.expense,
            currency: 'COP',
            date: DateTime(2026, 4, 1),
          ),
          // Oculto: mismo tipo y fecha, pero en otra moneda.
          item(
            id: 'usd',
            type: TransactionType.expense,
            currency: 'USD',
            date: DateTime(2026, 4, 1),
          ),
        ],
      );

      expect(find.byType(TransactionRow), findsOneWidget);
    });

    testWidgets('requiredCurrency null conserva el comportamiento actual', (
      tester,
    ) async {
      await pumpWithItems(
        tester,
        requiredType: TransactionType.expense,
        items: [
          item(
            id: 'cop',
            type: TransactionType.expense,
            currency: 'COP',
            date: DateTime(2026, 4, 1),
          ),
          item(
            id: 'usd',
            type: TransactionType.expense,
            currency: 'USD',
            date: DateTime(2026, 4, 1),
          ),
        ],
      );

      expect(find.byType(TransactionRow), findsNWidgets(2));
    });

    testWidgets('#4: un movimiento que ya tiene deuda no es enlazable', (
      tester,
    ) async {
      await pumpWithItems(
        tester,
        requiredType: TransactionType.expense,
        items: [
          // Visible: gasto elegible sin deuda.
          item(
            id: 'free',
            type: TransactionType.expense,
            date: DateTime(2026, 4, 1),
          ),
          // Oculto: gasto correcto y en fecha, pero ya atribuido a otra deuda.
          item(
            id: 'already-linked',
            type: TransactionType.expense,
            date: DateTime(2026, 4, 1),
            debtId: 'otra-deuda',
          ),
        ],
      );

      expect(find.byType(TransactionRow), findsOneWidget);
    });
  });

  testWidgets(
      'tipo requerido: el sheet de Filtros no ofrece TIPO y aplica solo ese tipo (#44)',
      (tester) async {
    final watchTags = MockWatchTags();
    when(watchTags.call).thenAnswer((_) => Stream.value(const Right(<Tag>[])));
    getIt.registerFactory<UnifiedFiltersCubit>(
      () => UnifiedFiltersCubit(watchTags),
    );
    addTearDown(getIt.reset);
    when(() => listCubit.updateFilter(any())).thenAnswer((_) async {});

    await pump(
      tester,
      linkMode: TransactionsLinkMode(
        bannerTitle: 'Enlazar a Crédito · Yo debo',
        bannerBody: 'body',
        onCancel: () {},
        onLinkTransaction: (_) async {},
        requiredType: TransactionType.expense,
        notBefore: DateTime(2000),
      ),
    );

    await tester.tap(find.byTooltip('Filtros'));
    await tester.pumpAndSettle();

    // The type is an invariant of the link flow, not a selectable filter.
    expect(find.text('TIPO'), findsNothing);
    expect(find.text('FECHA'), findsOneWidget);

    // Even "Limpiar todo" cannot reopen the list to the other types.
    await tester.tap(find.text('Limpiar todo'));
    await tester.pump();
    await tester.tap(find.text('Aplicar'));
    await tester.pumpAndSettle();

    final applied = verify(() => listCubit.updateFilter(captureAny()))
        .captured
        .single as TransactionFilter;
    expect(applied.types, {TransactionType.expense});
  });
}
