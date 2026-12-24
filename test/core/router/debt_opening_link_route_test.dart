import 'dart:async';
import 'dart:io';

import 'package:billetudo/core/di/injection.dart';
import 'package:billetudo/core/l10n/gen/app_localizations.dart';
import 'package:billetudo/core/router/app_router.dart';
import 'package:billetudo/core/theme/app_theme.dart';
import 'package:billetudo/features/accounts/domain/usecases/has_any_active_account.dart';
import 'package:billetudo/features/accounts/domain/usecases/watch_active_accounts_count.dart';
import 'package:billetudo/features/accounts/presentation/widgets/account_gate_bridge_sheet.dart';
import 'package:billetudo/features/accounts/presentation/widgets/account_gate_copy.dart';
import 'package:billetudo/features/accounts/presentation/widgets/account_gated_route.dart';
import 'package:billetudo/features/debts/domain/entities/debt.dart';
import 'package:billetudo/features/debts/presentation/cubit/debt_opening_link_draft.dart';
import 'package:billetudo/features/debts/presentation/cubit/debt_opening_link_selection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';

class MockHasAnyActiveAccount extends Mock implements HasAnyActiveAccount {}

class MockWatchActiveAccountsCount extends Mock
    implements WatchActiveAccountsCount {}

/// `15-gate-cuenta.md` HU-03/HU-04: the "enlazar el registro inicial" picker
/// (`/deudas/enlazar-registro`) requires an account, exactly like the other
/// link-existing flows. Without one it shows the `linkMovement` bridge instead
/// of an empty picker; cancelling pops the route with no result (nothing was
/// linked).
///
/// The router below mirrors `app_router.dart`'s shape, including the route
/// order: the picker path is declared **before** the `/deudas` stack, because
/// `/deudas/:id` would otherwise capture "enlazar-registro" as a debt id.
void main() {
  late StreamController<bool> hasAnyController;

  setUp(() {
    hasAnyController = StreamController<bool>.broadcast();
    final hasAnyActiveAccount = MockHasAnyActiveAccount();
    when(hasAnyActiveAccount.call).thenAnswer((_) => hasAnyController.stream);
    getIt.registerFactory<HasAnyActiveAccount>(() => hasAnyActiveAccount);
    final watchActiveAccountsCount = MockWatchActiveAccountsCount();
    when(watchActiveAccountsCount.call).thenAnswer(
      (_) => hasAnyController.stream.map((hasAny) => hasAny ? 1 : 0),
    );
    getIt.registerFactory<WatchActiveAccountsCount>(
      () => watchActiveAccountsCount,
    );
  });

  tearDown(getIt.reset);
  tearDown(() => hasAnyController.close());

  GoRouter buildRouter() => GoRouter(
        initialLocation: AppRoutes.debts,
        routes: [
          // Same order as production: the picker route comes before the
          // Deudas stack.
          GoRoute(
            path: AppRoutes.debtOpeningLink,
            builder: (context, state) => AccountGatedRoute(
              surface: AccountGateSurface.linkMovement,
              builder: (context) {
                final draft = state.extra;
                return Scaffold(
                  body: Text(
                    draft is DebtOpeningLinkDraft
                        ? 'picker-${draft.debtName}'
                        : 'missing-draft',
                  ),
                );
              },
            ),
          ),
          GoRoute(
            path: AppRoutes.debts,
            builder: (context, state) => const Scaffold(body: Text('deudas')),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) => Scaffold(
                  body: Text('debt-${state.pathParameters['id']}'),
                ),
              ),
            ],
          ),
        ],
      );

  DebtOpeningLinkDraft buildDraft() => DebtOpeningLinkDraft(
        debtName: 'Crédito vehicular',
        direction: DebtDirection.iOwe,
        currency: 'COP',
        startDate: DateTime(2026, 3, 10),
      );

  Future<GoRouter> pumpApp(WidgetTester tester) async {
    final router = buildRouter();
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        theme: AppTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
    await tester.pump();
    return router;
  }

  test('la ruta es un segmento propio bajo /deudas', () {
    expect(AppRoutes.debtOpeningLink, '/deudas/enlazar-registro');
  });

  // The behavioral tests above mount a router that mirrors production. This
  // one guards production's own wiring, read straight from the source (the
  // same technique `tier0_test.dart` uses for `app_router.dart`): a regression
  // here is invisible to the mirrored router. Two things are load-bearing:
  //  - declaration order: `/deudas/:id` swallows "enlazar-registro" as a debt
  //    id if the child route is matched first;
  //  - the route must stay behind the `linkMovement` account gate (no
  //    account → no movements → the bridge, never an empty picker), and must
  //    redirect when it arrives without its draft.
  test(
    'producción: se declara antes de /deudas, con el puente linkMovement y '
    'redirect sin draft',
    () {
      final source =
          File('lib/core/router/app_router.dart').readAsStringSync();

      final pickerIndex = source.indexOf('_debtOpeningLinkRoute(),');
      final debtsIndex = source.indexOf('_debtsRoute(),');
      expect(
        pickerIndex,
        greaterThan(-1),
        reason: 'falta _debtOpeningLinkRoute() en la lista de rutas',
      );
      expect(
        debtsIndex,
        greaterThan(-1),
        reason: 'falta _debtsRoute() en la lista de rutas',
      );
      expect(
        pickerIndex,
        lessThan(debtsIndex),
        reason: 'la ruta debe declararse antes de /deudas o `/deudas/:id` '
            'captura "enlazar-registro" como id de deuda',
      );

      final routeStart = source.indexOf('_debtOpeningLinkRoute() => GoRoute(');
      expect(routeStart, greaterThan(-1), reason: 'falta la definición');
      final routeEnd = source.indexOf(
        '// Movimientos in Deudas link mode',
        routeStart,
      );
      expect(routeEnd, greaterThan(routeStart));
      final routeBody = source.substring(routeStart, routeEnd);

      expect(
        routeBody,
        contains('AccountGateSurface.linkMovement'),
        reason: 'sin cuentas activas el selector debe mostrar el puente, no '
            'una lista vacía (15-gate-cuenta.md HU-03/HU-04)',
      );
      expect(
        routeBody,
        contains('state.extra is DebtOpeningLinkDraft'),
        reason: 'sin el draft no hay deuda que nombrar ni filtros que aplicar',
      );
      expect(
        routeBody,
        contains('DebtOpeningLinkModePage(draft: draft)'),
        reason: 'el builder debe montar el selector real con el draft',
      );
    },
  );

  testWidgets(
    'sin cuentas activas muestra el puente de linkMovement y no monta el '
    'selector',
    (tester) async {
      final router = await pumpApp(tester);

      unawaited(
        router.push<DebtOpeningLinkSelection>(
          AppRoutes.debtOpeningLink,
          extra: buildDraft(),
        ),
      );
      await tester.pump();
      hasAnyController.add(false);
      await tester.pumpAndSettle();

      expect(find.byType(AccountGateBridgeSheet), findsOneWidget);
      expect(find.text('picker-Crédito vehicular'), findsNothing);

      final context = tester.element(find.byType(AccountGateBridgeSheet));
      final l10n = AppLocalizations.of(context);
      expect(find.text(l10n.accountGateLinkMovementTitle), findsOneWidget);
      expect(find.text(l10n.accountGateLinkMovementMessage), findsOneWidget);
    },
  );

  testWidgets('cancelar el puente vuelve sin valor', (tester) async {
    final router = await pumpApp(tester);

    var returned = false;
    DebtOpeningLinkSelection? result;
    unawaited(
      router
          .push<DebtOpeningLinkSelection>(
        AppRoutes.debtOpeningLink,
        extra: buildDraft(),
      )
          .then((value) {
        returned = true;
        result = value;
      }),
    );
    await tester.pump();
    hasAnyController.add(false);
    await tester.pumpAndSettle();

    final l10n = AppLocalizations.of(
      tester.element(find.byType(AccountGateBridgeSheet)),
    );
    await tester.tap(find.text(l10n.accountGateNotNow));
    await tester.pumpAndSettle();

    expect(returned, isTrue);
    expect(result, isNull);
    expect(find.text('picker-Crédito vehicular'), findsNothing);
    // Back where the user was: the debts list, not a half-built picker.
    expect(find.text('deudas'), findsOneWidget);
  });

  testWidgets('con al menos una cuenta activa monta el selector', (
    tester,
  ) async {
    final router = await pumpApp(tester);

    unawaited(
      router.push<DebtOpeningLinkSelection>(
        AppRoutes.debtOpeningLink,
        extra: buildDraft(),
      ),
    );
    await tester.pump();
    hasAnyController.add(true);
    await tester.pumpAndSettle();

    expect(find.byType(AccountGateBridgeSheet), findsNothing);
    expect(find.text('picker-Crédito vehicular'), findsOneWidget);
  });
}
