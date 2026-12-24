import 'package:billetudo/core/error/result.dart';
import 'package:billetudo/features/accounts/domain/entities/account_with_balance.dart';
import 'package:billetudo/features/accounts/domain/usecases/watch_accounts.dart';
import 'package:billetudo/features/debts/domain/entities/debt.dart';
import 'package:billetudo/features/debts/domain/entities/debt_detail.dart';
import 'package:billetudo/features/debts/domain/entities/debt_draft.dart';
import 'package:billetudo/features/debts/domain/entities/debt_ledger_entry.dart';
import 'package:billetudo/features/debts/domain/services/debt_opening_link_rules.dart';
import 'package:billetudo/features/debts/domain/usecases/create_debt.dart';
import 'package:billetudo/features/debts/domain/usecases/create_debt_with_linked_movement.dart';
import 'package:billetudo/features/debts/domain/usecases/create_debt_with_opening_movement.dart';
import 'package:billetudo/features/debts/domain/usecases/delete_debt.dart';
import 'package:billetudo/features/debts/domain/usecases/update_debt.dart';
import 'package:billetudo/features/debts/domain/usecases/update_initial_movement.dart';
import 'package:billetudo/features/debts/domain/usecases/watch_debt_detail.dart';
import 'package:billetudo/features/debts/presentation/cubit/debt_form_cubit.dart';
import 'package:billetudo/features/debts/presentation/cubit/debt_form_state.dart';
import 'package:billetudo/features/debts/presentation/cubit/debt_opening_link_draft.dart';
import 'package:billetudo/features/debts/presentation/cubit/debt_opening_link_selection.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../accounts/account_fixtures.dart';
import 'debts_presentation_fixtures.dart';

class MockCreateDebt extends Mock implements CreateDebt {}

class MockCreateDebtWithOpeningMovement extends Mock
    implements CreateDebtWithOpeningMovement {}

class MockCreateDebtWithLinkedMovement extends Mock
    implements CreateDebtWithLinkedMovement {}

class MockUpdateDebt extends Mock implements UpdateDebt {}

class MockUpdateInitialMovement extends Mock implements UpdateInitialMovement {}

class MockDeleteDebt extends Mock implements DeleteDebt {}

class MockWatchDebtDetail extends Mock implements WatchDebtDetail {}

class MockWatchAccounts extends Mock implements WatchAccounts {}

void main() {
  late MockCreateDebt createDebt;
  late MockCreateDebtWithOpeningMovement createWithOpening;
  late MockCreateDebtWithLinkedMovement createWithLinked;
  late MockUpdateDebt updateDebt;
  late MockUpdateInitialMovement updateInitialMovement;
  late MockDeleteDebt deleteDebt;
  late MockWatchDebtDetail watchDebtDetail;
  late MockWatchAccounts watchAccounts;

  final account = buildAccountWithBalance(
    account: buildAccount(id: 'a1', name: 'Bancolombia'),
    balanceMinor: 900000000,
  );

  setUpAll(() {
    registerFallbackValue(
      const DebtDraft(
        name: 'x',
        direction: DebtDirection.iOwe,
        principalMinor: 0,
        currency: 'COP',
      ),
    );
    registerFallbackValue(DebtDirection.iOwe);
    registerFallbackValue(DateTime(2026));
  });

  setUp(() {
    createDebt = MockCreateDebt();
    createWithOpening = MockCreateDebtWithOpeningMovement();
    createWithLinked = MockCreateDebtWithLinkedMovement();
    updateDebt = MockUpdateDebt();
    updateInitialMovement = MockUpdateInitialMovement();
    deleteDebt = MockDeleteDebt();
    watchDebtDetail = MockWatchDebtDetail();
    watchAccounts = MockWatchAccounts();
    // No accounts by default; the registro-inicial flow is opted into per test.
    when(watchAccounts.call).thenAnswer(
      (_) => Stream.value(const Right(<AccountWithBalance>[])),
    );
  });

  DebtFormCubit build() => DebtFormCubit(
        createDebt,
        createWithOpening,
        createWithLinked,
        updateDebt,
        updateInitialMovement,
        deleteDebt,
        watchDebtDetail,
        watchAccounts,
      );

  blocTest<DebtFormCubit, DebtFormState>(
    'load(null): abre un formulario vacío listo',
    build: build,
    act: (cubit) => cubit.load(null),
    expect: () => [
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.ready)
          .having((s) => s.isEditing, 'isEditing', false),
    ],
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'load(id): prellena desde la deuda existente',
    setUp: () => when(() => watchDebtDetail.call('d1')).thenAnswer(
      (_) => Stream.value(
        Right(
          DebtDetail(
            debt: buildDebt(
              name: 'Crédito vehicular',
              principalMinor: 4200000000,
              counterparty: 'Banco',
              interestRateBps: 1850,
              accrualMode: DebtAccrualMode.auto,
            ),
            balance: buildBalance(),
            ledger: const [],
          ),
        ),
      ),
    ),
    build: build,
    act: (cubit) => cubit.load('d1'),
    expect: () => [
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.ready)
          .having((s) => s.isEditing, 'isEditing', true)
          .having((s) => s.name, 'name', 'Crédito vehicular')
          .having((s) => s.amountMinor, 'amountMinor', 4200000000)
          .having((s) => s.counterparty, 'counterparty', 'Banco')
          .having((s) => s.rateText, 'rateText', '18,5')
          .having((s) => s.accrualMode, 'accrualMode', DebtAccrualMode.auto),
    ],
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'load(id) con registro: el héroe muestra el monto del movimiento, no el '
    'principal (0)',
    setUp: () => when(() => watchDebtDetail.call('d1')).thenAnswer(
      (_) => Stream.value(
        Right(
          buildDebtDetail(
            debt: buildDebt(
              principalMinor: 0,
              initialTransactionId: 't-open',
            ),
            ledger: [
              buildLedgerEntry(
                id: 't-open',
                kind: DebtLedgerKind.cashDisbursement,
                effectMinor: 4200000000,
                transactionId: 't-open',
              ),
            ],
          ),
        ),
      ),
    ),
    build: build,
    act: (cubit) => cubit.load('d1'),
    expect: () => [
      isA<DebtFormState>()
          .having((s) => s.amountMinor, 'amountMinor', 4200000000)
          .having((s) => s.openingBaselineMinor, 'baseline', 4200000000)
          .having((s) => s.initialTransactionId, 'txId', 't-open'),
    ],
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'fix 9: load(id) con SOLO el movimiento de apertura marca '
    'hasNonOpeningMovements en false',
    setUp: () => when(() => watchDebtDetail.call('d1')).thenAnswer(
      (_) => Stream.value(
        Right(
          buildDebtDetail(
            debt: buildDebt(
              principalMinor: 0,
              initialTransactionId: 't-open',
            ),
            ledger: [
              buildLedgerEntry(
                id: 't-open',
                kind: DebtLedgerKind.cashDisbursement,
                effectMinor: 4200000000,
                transactionId: 't-open',
              ),
            ],
          ),
        ),
      ),
    ),
    build: build,
    act: (cubit) => cubit.load('d1'),
    expect: () => [
      isA<DebtFormState>().having(
          (s) => s.hasNonOpeningMovements, 'hasNonOpeningMovements', false),
    ],
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'fix 9: load(id) con un abono además de la apertura marca '
    'hasNonOpeningMovements en true',
    setUp: () => when(() => watchDebtDetail.call('d1')).thenAnswer(
      (_) => Stream.value(
        Right(
          buildDebtDetail(
            debt: buildDebt(
              principalMinor: 0,
              initialTransactionId: 't-open',
            ),
            ledger: [
              buildLedgerEntry(
                id: 'l-abono',
                kind: DebtLedgerKind.cashPayment,
                effectMinor: -50000,
                transactionId: 't-abono',
              ),
              buildLedgerEntry(
                id: 't-open',
                kind: DebtLedgerKind.cashDisbursement,
                effectMinor: 4200000000,
                transactionId: 't-open',
              ),
            ],
          ),
        ),
      ),
    ),
    build: build,
    act: (cubit) => cubit.load('d1'),
    expect: () => [
      isA<DebtFormState>().having(
          (s) => s.hasNonOpeningMovements, 'hasNonOpeningMovements', true),
    ],
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'submit con saldo positivo y sin cuentas ofrece igual el registro '
    'inicial (item 2): el gate de cuenta solo llega si el usuario elige '
    '"elegir cuenta" (15-gate-cuenta.md)',
    build: build,
    seed: () => const DebtFormState(
      status: DebtFormStatus.ready,
      name: 'Préstamo',
      amountMinor: 500000,
    ),
    act: (cubit) => cubit.submit(),
    expect: () => [
      isA<DebtFormState>().having(
        (s) => s.prompt,
        'prompt',
        const DebtChooseRegistroPrompt(),
      ),
    ],
    verify: (_) => verifyNever(() => createDebt.call(any())),
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'refreshAccounts recarga la lista de cuentas activas',
    setUp: () => when(() => watchAccounts.call())
        .thenAnswer((_) => Stream.value(Right([account]))),
    build: build,
    seed: () => const DebtFormState(
      status: DebtFormStatus.ready,
      name: 'Préstamo',
      amountMinor: 500000,
    ),
    act: (cubit) => cubit.refreshAccounts(),
    expect: () => [
      isA<DebtFormState>().having((s) => s.accounts, 'accounts', [account]),
    ],
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'submit con monto y cuentas ofrece el registro inicial (item 2)',
    build: build,
    seed: () => DebtFormState(
      status: DebtFormStatus.ready,
      name: 'Préstamo',
      amountMinor: 500000,
      accounts: [account],
    ),
    act: (cubit) => cubit.submit(),
    expect: () => [
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.ready)
          .having((s) => s.prompt, 'prompt', isA<DebtChooseRegistroPrompt>()),
    ],
    verify: (_) {
      verifyNever(() => createDebt.call(any()));
      verifyNever(
        () => createWithOpening.call(
          draft: any(named: 'draft'),
          accountId: any(named: 'accountId'),
          date: any(named: 'date'),
        ),
      );
    },
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'chooseSoloDeuda crea la deuda sin movimiento',
    setUp: () => when(() => createDebt.call(any()))
        .thenAnswer((_) async => Right(buildDebt())),
    build: build,
    seed: () => DebtFormState(
      status: DebtFormStatus.ready,
      name: 'Préstamo',
      amountMinor: 500000,
      accounts: [account],
      prompt: const DebtChooseRegistroPrompt(),
    ),
    act: (cubit) => cubit.chooseSoloDeuda(),
    expect: () => [
      isA<DebtFormState>().having((s) => s.prompt, 'prompt', isNull),
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.saving),
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.saved),
    ],
    verify: (_) => verify(() => createDebt.call(any())).called(1),
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'createWithOpeningMovement crea deuda + desembolso y llega a saved',
    setUp: () => when(
      () => createWithOpening.call(
        draft: any(named: 'draft'),
        accountId: any(named: 'accountId'),
        date: any(named: 'date'),
      ),
    ).thenAnswer((_) async => Right(buildDebt())),
    build: build,
    seed: () => DebtFormState(
      status: DebtFormStatus.ready,
      name: 'Préstamo',
      amountMinor: 500000,
      accounts: [account],
      prompt: const DebtChooseRegistroPrompt(),
    ),
    act: (cubit) => cubit.createWithOpeningMovement('a1'),
    expect: () => [
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.saving)
          .having((s) => s.prompt, 'prompt', isNull),
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.saved),
    ],
    verify: (_) => verify(
      () => createWithOpening.call(
        draft: any(named: 'draft'),
        accountId: 'a1',
        date: any(named: 'date'),
      ),
    ).called(1),
  );

  group('movimiento existente como registro inicial (etapa plumbing)', () {
    final selection = DebtOpeningLinkSelection(
      transactionId: 't-mov',
      amountMinor: 750000,
      date: DateTime(2026, 3, 10),
      note: 'Sueldo',
      categoryName: 'Salario',
    );

    blocTest<DebtFormCubit, DebtFormState>(
      'attachOpeningMovement deriva el monto del movimiento y recuerda el '
      'tecleado',
      build: build,
      seed: () => const DebtFormState(
        status: DebtFormStatus.ready,
        name: 'Préstamo',
        amountMinor: 500000,
      ),
      act: (cubit) => cubit.attachOpeningMovement(selection),
      expect: () => [
        isA<DebtFormState>()
            .having((s) => s.hasLinkedOpeningMovement, 'hasLinked', true)
            .having((s) => s.linkedOpeningMovement, 'selection', selection)
            .having((s) => s.amountMinor, 'amountMinor', 750000)
            .having((s) => s.amountBeforeLinkMinor, 'typedBefore', 500000),
      ],
    );

    blocTest<DebtFormCubit, DebtFormState>(
      're-elegir un movimiento no pisa el monto tecleado original',
      build: build,
      seed: () => DebtFormState(
        status: DebtFormStatus.ready,
        name: 'Préstamo',
        amountMinor: 750000,
        amountBeforeLinkMinor: 500000,
        linkedOpeningMovement: selection,
      ),
      act: (cubit) => cubit.attachOpeningMovement(
        DebtOpeningLinkSelection(
          transactionId: 't-otro',
          amountMinor: 900000,
          date: DateTime(2026, 4, 1),
          note: 'Venta',
          categoryName: 'Otros ingresos',
        ),
      ),
      expect: () => [
        isA<DebtFormState>()
            .having((s) => s.amountMinor, 'amountMinor', 900000)
            .having((s) => s.amountBeforeLinkMinor, 'typedBefore', 500000)
            .having(
              (s) => s.linkedOpeningMovement?.transactionId,
              'transactionId',
              't-otro',
            ),
      ],
    );

    blocTest<DebtFormCubit, DebtFormState>(
      'clearOpeningMovement restaura el monto que el usuario había tecleado',
      build: build,
      seed: () => DebtFormState(
        status: DebtFormStatus.ready,
        name: 'Préstamo',
        amountMinor: 750000,
        amountBeforeLinkMinor: 500000,
        linkedOpeningMovement: selection,
      ),
      act: (cubit) => cubit.clearOpeningMovement(),
      expect: () => [
        isA<DebtFormState>()
            .having((s) => s.hasLinkedOpeningMovement, 'hasLinked', false)
            .having((s) => s.linkedOpeningMovement, 'selection', isNull)
            .having((s) => s.amountBeforeLinkMinor, 'typedBefore', isNull)
            .having((s) => s.amountMinor, 'amountMinor', 500000),
      ],
    );

    blocTest<DebtFormCubit, DebtFormState>(
      'attachOpeningMovement en edición se rechaza con ValidationFailure y no '
      'toca el monto',
      build: build,
      seed: () => const DebtFormState(
        status: DebtFormStatus.ready,
        id: 'd1',
        name: 'Crédito',
        amountMinor: 200000,
      ),
      act: (cubit) => cubit.attachOpeningMovement(selection),
      expect: () => [
        isA<DebtFormState>()
            .having((s) => s.hasLinkedOpeningMovement, 'hasLinked', false)
            .having(
              (s) => s.failedField,
              'failedField',
              DebtOpeningLinkRules.fieldTransactionId,
            )
            .having((s) => s.failure, 'failure', isA<ValidationFailure>())
            .having((s) => s.amountMinor, 'amountMinor', 200000),
      ],
    );

    blocTest<DebtFormCubit, DebtFormState>(
      'submit con movimiento enlazado crea la deuda sin abrir la hoja y con '
      'el monto del movimiento',
      setUp: () => when(
        () => createWithLinked.call(
          draft: any(named: 'draft'),
          transactionId: any(named: 'transactionId'),
        ),
      ).thenAnswer((_) async => Right(buildDebt())),
      build: build,
      seed: () => DebtFormState(
        status: DebtFormStatus.ready,
        name: 'Préstamo',
        amountMinor: 750000,
        amountBeforeLinkMinor: 500000,
        linkedOpeningMovement: selection,
      ),
      act: (cubit) => cubit.submit(),
      expect: () => [
        isA<DebtFormState>()
            .having((s) => s.status, 'status', DebtFormStatus.saving)
            .having((s) => s.prompt, 'prompt', isNull),
        isA<DebtFormState>()
            .having((s) => s.status, 'status', DebtFormStatus.saved)
            .having((s) => s.prompt, 'prompt', isNull),
      ],
      verify: (_) {
        final draft = verify(
          () => createWithLinked.call(
            draft: captureAny(named: 'draft'),
            transactionId: 't-mov',
          ),
        ).captured.single as DebtDraft;
        expect(draft.principalMinor, 750000);
        verifyNever(() => createWithOpening.call(
              draft: any(named: 'draft'),
              accountId: any(named: 'accountId'),
              date: any(named: 'date'),
            ));
        verifyNever(() => createDebt.call(any()));
      },
    );

    blocTest<DebtFormCubit, DebtFormState>(
      'submit con movimiento enlazado que el dominio rechaza queda en '
      'ready + failure',
      setUp: () => when(
        () => createWithLinked.call(
          draft: any(named: 'draft'),
          transactionId: any(named: 'transactionId'),
        ),
      ).thenAnswer(
        (_) async => const Left(
          ValidationFailure(
            'the movement is already linked to another debt',
            field: DebtOpeningLinkRules.fieldTransactionId,
          ),
        ),
      ),
      build: build,
      seed: () => DebtFormState(
        status: DebtFormStatus.ready,
        name: 'Préstamo',
        amountMinor: 750000,
        linkedOpeningMovement: selection,
      ),
      act: (cubit) => cubit.submit(),
      expect: () => [
        isA<DebtFormState>()
            .having((s) => s.status, 'status', DebtFormStatus.saving),
        isA<DebtFormState>()
            .having((s) => s.status, 'status', DebtFormStatus.ready)
            .having(
              (s) => s.failedField,
              'failedField',
              DebtOpeningLinkRules.fieldTransactionId,
            )
            .having((s) => s.failure, 'failure', isA<ValidationFailure>()),
      ],
    );

    // A non-validation failure (the movement was deleted/failed at the DB) must
    // still point at the movement field: otherwise the page has nothing to
    // react to and the user retries the same failing CTA with no feedback.
    blocTest<DebtFormCubit, DebtFormState>(
      'submit con movimiento enlazado y failure no-validation también marca el '
      'campo del movimiento',
      setUp: () => when(
        () => createWithLinked.call(
          draft: any(named: 'draft'),
          transactionId: any(named: 'transactionId'),
        ),
      ).thenAnswer(
        (_) async => const Left(NotFoundFailure('transaction not found')),
      ),
      build: build,
      seed: () => DebtFormState(
        status: DebtFormStatus.ready,
        name: 'Préstamo',
        amountMinor: 750000,
        linkedOpeningMovement: selection,
      ),
      act: (cubit) => cubit.submit(),
      expect: () => [
        isA<DebtFormState>()
            .having((s) => s.status, 'status', DebtFormStatus.saving),
        isA<DebtFormState>()
            .having((s) => s.status, 'status', DebtFormStatus.ready)
            .having(
              (s) => s.failedField,
              'failedField',
              DebtOpeningLinkRules.fieldTransactionId,
            )
            .having((s) => s.failure, 'failure', isA<NotFoundFailure>()),
      ],
    );
  });

  group('coherencia del enlace con dirección/moneda/fecha de inicio', () {
    final link = DebtOpeningLinkSelection(
      transactionId: 't-mov',
      amountMinor: 750000,
      date: DateTime(2026, 3, 10),
      note: 'Sueldo',
    );

    DebtFormState linkedState({String currency = 'COP'}) => DebtFormState(
          status: DebtFormStatus.ready,
          name: 'Préstamo',
          amountMinor: 750000,
          amountBeforeLinkMinor: 500000,
          currency: currency,
          linkedOpeningMovement: link,
          startDate: DateTime(2026, 3, 10),
        );

    blocTest<DebtFormCubit, DebtFormState>(
      'cambiar la dirección quita el enlace y restaura el monto tecleado',
      build: build,
      seed: linkedState,
      act: (cubit) => cubit.directionChanged(DebtDirection.owedToMe),
      expect: () => [
        isA<DebtFormState>()
            .having((s) => s.direction, 'direction', DebtDirection.owedToMe)
            .having((s) => s.hasLinkedOpeningMovement, 'hasLinked', false)
            .having((s) => s.linkedOpeningMovement, 'selection', isNull)
            .having((s) => s.amountBeforeLinkMinor, 'typedBefore', isNull)
            .having((s) => s.amountMinor, 'amountMinor', 500000),
      ],
    );

    blocTest<DebtFormCubit, DebtFormState>(
      'cambiar la moneda quita el enlace y restaura el monto tecleado',
      build: build,
      seed: linkedState,
      act: (cubit) => cubit.currencyChanged('USD'),
      expect: () => [
        isA<DebtFormState>()
            .having((s) => s.currency, 'currency', 'USD')
            .having((s) => s.hasLinkedOpeningMovement, 'hasLinked', false)
            .having((s) => s.amountMinor, 'amountMinor', 500000),
      ],
    );

    blocTest<DebtFormCubit, DebtFormState>(
      'cambiar la fecha de inicio al día posterior al movimiento quita el '
      'enlace (el movimiento ya no cae dentro de la deuda)',
      build: build,
      seed: linkedState,
      act: (cubit) => cubit.startDateChanged(DateTime(2026, 3, 11)),
      expect: () => [
        isA<DebtFormState>()
            .having((s) => s.startDate, 'startDate', DateTime(2026, 3, 11))
            .having((s) => s.hasLinkedOpeningMovement, 'hasLinked', false)
            .having((s) => s.amountMinor, 'amountMinor', 500000),
      ],
    );

    // The eligibility rule only rejects movements dated BEFORE the start day,
    // so moving the start date back keeps the movement eligible: the link must
    // survive instead of being dropped for any day change.
    blocTest<DebtFormCubit, DebtFormState>(
      'mover la fecha de inicio antes del movimiento conserva el enlace',
      build: build,
      seed: linkedState,
      act: (cubit) => cubit.startDateChanged(DateTime(2026, 3, 9)),
      expect: () => [
        isA<DebtFormState>()
            .having((s) => s.startDate, 'startDate', DateTime(2026, 3, 9))
            .having((s) => s.hasLinkedOpeningMovement, 'hasLinked', true)
            .having(
              (s) => s.linkedOpeningMovement?.transactionId,
              'transactionId',
              link.transactionId,
            )
            .having((s) => s.amountMinor, 'amountMinor', 750000)
            .having((s) => s.amountBeforeLinkMinor, 'typedBefore', 500000),
      ],
    );

    blocTest<DebtFormCubit, DebtFormState>(
      'mover la fecha de inicio al mismo día del movimiento conserva el enlace',
      build: build,
      seed: linkedState,
      act: (cubit) => cubit.startDateChanged(DateTime(2026, 3, 10, 18)),
      expect: () => [
        isA<DebtFormState>()
            .having((s) => s.startDate, 'startDate', DateTime(2026, 3, 10, 18))
            .having((s) => s.hasLinkedOpeningMovement, 'hasLinked', true),
      ],
    );

    blocTest<DebtFormCubit, DebtFormState>(
      're-elegir la misma dirección no emite ni quita el enlace',
      build: build,
      seed: linkedState,
      act: (cubit) => cubit.directionChanged(DebtDirection.iOwe),
      expect: () => <DebtFormState>[],
      verify: (cubit) => expect(cubit.state.hasLinkedOpeningMovement, isTrue),
    );

    blocTest<DebtFormCubit, DebtFormState>(
      'sin movimiento enlazado cambiar la moneda no toca el monto',
      build: build,
      seed: () => const DebtFormState(
        status: DebtFormStatus.ready,
        name: 'Préstamo',
        amountMinor: 500000,
      ),
      act: (cubit) => cubit.currencyChanged('USD'),
      expect: () => [
        isA<DebtFormState>()
            .having((s) => s.currency, 'currency', 'USD')
            .having((s) => s.amountMinor, 'amountMinor', 500000)
            .having((s) => s.hasLinkedOpeningMovement, 'hasLinked', false),
      ],
    );
  });

  group('openingLinkDraft (contexto del selector)', () {
    // The picker filters by what it receives here: if the getter read a stale
    // snapshot instead of the live form values, a debt whose direction/currency
    // /start day was just changed would open a picker that offers movements the
    // create step would then reject.
    test('usa el nombre, la dirección, la moneda y la fecha vivos del form',
        () async {
      final cubit = build();
      addTearDown(cubit.close);
      await cubit.load(null);

      cubit.nameChanged('Préstamo');
      cubit.directionChanged(DebtDirection.owedToMe);
      cubit.currencyChanged('USD');
      cubit.startDateChanged(DateTime(2026, 3, 10));

      expect(
        cubit.openingLinkDraft,
        DebtOpeningLinkDraft(
          debtName: 'Préstamo',
          direction: DebtDirection.owedToMe,
          currency: 'USD',
          startDate: DateTime(2026, 3, 10),
        ),
      );
    });
  });

  group('linkedOpeningMovementTitle', () {
    DebtOpeningLinkSelection linked({String? note, String? categoryName}) =>
        DebtOpeningLinkSelection(
          transactionId: 't-mov',
          amountMinor: 1000,
          date: DateTime(2026, 3, 10),
          note: note,
          categoryName: categoryName,
        );

    test('usa la nota del movimiento cuando existe', () {
      expect(
        DebtFormState(
          linkedOpeningMovement: linked(
            note: 'Sueldo',
            categoryName: 'Salario',
          ),
        ).linkedOpeningMovementTitle,
        'Sueldo',
      );
    });

    test('cae al nombre de la categoría cuando no hay nota', () {
      expect(
        DebtFormState(
          linkedOpeningMovement: linked(note: '', categoryName: 'Salario'),
        ).linkedOpeningMovementTitle,
        'Salario',
      );
    });

    test('es null sin nota ni categoría (la UI pone el fallback)', () {
      expect(
        DebtFormState(linkedOpeningMovement: linked())
            .linkedOpeningMovementTitle,
        isNull,
      );
    });

    test('es null cuando no hay movimiento enlazado', () {
      expect(const DebtFormState().linkedOpeningMovementTitle, isNull);
    });
  });

  blocTest<DebtFormCubit, DebtFormState>(
    'submit con nombre inválido marca el campo (sin flash de saving)',
    build: build,
    seed: () => const DebtFormState(status: DebtFormStatus.ready),
    act: (cubit) => cubit.submit(),
    expect: () => [
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.ready)
          .having((s) => s.failedField, 'failedField', DebtDraft.fieldName),
    ],
    verify: (_) => verifyNever(() => createDebt.call(any())),
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'submit con saldo 0 marca el héroe y no crea la deuda',
    build: build,
    seed: () => const DebtFormState(
      status: DebtFormStatus.ready,
      name: 'Préstamo',
      amountMinor: 0,
    ),
    act: (cubit) => cubit.submit(),
    expect: () => [
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.ready)
          .having(
            (s) => s.failedField,
            'failedField',
            DebtDraft.fieldPrincipalMinor,
          ),
    ],
    verify: (_) => verifyNever(() => createDebt.call(any())),
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'submit con vencimiento anterior al inicio marca la fecha y no crea',
    build: build,
    seed: () => DebtFormState(
      status: DebtFormStatus.ready,
      name: 'Préstamo',
      amountMinor: 500000,
      startDate: DateTime(2025, 6, 15),
      dueDate: DateTime(2025, 6, 15),
    ),
    act: (cubit) => cubit.submit(),
    expect: () => [
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.ready)
          .having((s) => s.failedField, 'failedField', DebtDraft.fieldDueDate),
    ],
    verify: (_) => verifyNever(() => createDebt.call(any())),
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'editar con registro y cambiar el saldo pide confirmar el registro (2b)',
    setUp: () => when(() => updateDebt.call(
          any(),
          directionChanged: any(named: 'directionChanged'),
          hasNonOpeningMovements: any(named: 'hasNonOpeningMovements'),
        )).thenAnswer((_) async => Right(buildDebt())),
    build: build,
    seed: () => const DebtFormState(
      status: DebtFormStatus.ready,
      id: 'd1',
      name: 'Crédito',
      amountMinor: 200,
      openingBaselineMinor: 100,
      initialTransactionId: 't-open',
    ),
    act: (cubit) => cubit.submit(),
    expect: () => [
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.saving),
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.ready)
          .having(
            (s) => s.prompt,
            'prompt',
            isA<DebtConfirmUpdateRegistroPrompt>()
                .having((p) => p.fromMinor, 'from', 100)
                .having((p) => p.toMinor, 'to', 200),
          ),
    ],
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'confirmar el registro actualiza el movimiento y llega a saved (2b)',
    setUp: () {
      when(() => updateDebt.call(
            any(),
            directionChanged: any(named: 'directionChanged'),
            hasNonOpeningMovements: any(named: 'hasNonOpeningMovements'),
          )).thenAnswer((_) async => Right(buildDebt()));
      when(
        () => updateInitialMovement.call(
          transactionId: any(named: 'transactionId'),
          amountMinor: any(named: 'amountMinor'),
          direction: any(named: 'direction'),
        ),
      ).thenAnswer((_) async => const Right(unit));
    },
    build: build,
    seed: () => const DebtFormState(
      status: DebtFormStatus.ready,
      id: 'd1',
      name: 'Crédito',
      amountMinor: 200,
      openingBaselineMinor: 100,
      initialTransactionId: 't-open',
    ),
    act: (cubit) async {
      await cubit.submit();
      await cubit.confirmUpdateRegistro();
    },
    verify: (_) {
      verify(
        () => updateInitialMovement.call(
          transactionId: 't-open',
          amountMinor: 200,
          direction: DebtDirection.iOwe,
        ),
      ).called(1);
    },
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'cancelar el registro no toca el movimiento y llega a saved (2b)',
    setUp: () => when(() => updateDebt.call(
          any(),
          directionChanged: any(named: 'directionChanged'),
          hasNonOpeningMovements: any(named: 'hasNonOpeningMovements'),
        )).thenAnswer((_) async => Right(buildDebt())),
    build: build,
    seed: () => const DebtFormState(
      status: DebtFormStatus.ready,
      id: 'd1',
      name: 'Crédito',
      amountMinor: 200,
      openingBaselineMinor: 100,
      initialTransactionId: 't-open',
    ),
    act: (cubit) async {
      await cubit.submit();
      cubit.dismissUpdateRegistro();
    },
    verify: (_) {
      verifyNever(
        () => updateInitialMovement.call(
          transactionId: any(named: 'transactionId'),
          amountMinor: any(named: 'amountMinor'),
          direction: any(named: 'direction'),
        ),
      );
    },
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'editar con registro sin cambiar el saldo no pide confirmar (2b)',
    setUp: () => when(() => updateDebt.call(
          any(),
          directionChanged: any(named: 'directionChanged'),
          hasNonOpeningMovements: any(named: 'hasNonOpeningMovements'),
        )).thenAnswer((_) async => Right(buildDebt())),
    build: build,
    seed: () => const DebtFormState(
      status: DebtFormStatus.ready,
      id: 'd1',
      name: 'Crédito',
      amountMinor: 100,
      openingBaselineMinor: 100,
      initialTransactionId: 't-open',
    ),
    act: (cubit) => cubit.submit(),
    expect: () => [
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.saving),
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.saved)
          .having((s) => s.prompt, 'prompt', isNull),
    ],
    verify: (_) => verifyNever(
      () => updateInitialMovement.call(
        transactionId: any(named: 'transactionId'),
        amountMinor: any(named: 'amountMinor'),
        direction: any(named: 'direction'),
      ),
    ),
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'editar solo la dirección (sin tocar el saldo) re-sincroniza el tipo del '
    'movimiento en silencio, sin hoja (2b edge case)',
    setUp: () {
      when(() => updateDebt.call(
            any(),
            directionChanged: any(named: 'directionChanged'),
            hasNonOpeningMovements: any(named: 'hasNonOpeningMovements'),
          )).thenAnswer((_) async => Right(buildDebt()));
      when(
        () => updateInitialMovement.call(
          transactionId: any(named: 'transactionId'),
          amountMinor: any(named: 'amountMinor'),
          direction: any(named: 'direction'),
        ),
      ).thenAnswer((_) async => const Right(unit));
    },
    build: build,
    // Direction flipped (iOwe → owedToMe) but the opening figure is unchanged.
    seed: () => const DebtFormState(
      status: DebtFormStatus.ready,
      id: 'd1',
      name: 'Crédito',
      direction: DebtDirection.owedToMe,
      directionBaseline: DebtDirection.iOwe,
      amountMinor: 100,
      openingBaselineMinor: 100,
      initialTransactionId: 't-open',
    ),
    act: (cubit) => cubit.submit(),
    expect: () => [
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.saving),
      // No confirmation prompt: the type is derived, not a money decision.
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.saved)
          .having((s) => s.prompt, 'prompt', isNull),
    ],
    verify: (_) => verify(
      () => updateInitialMovement.call(
        transactionId: 't-open',
        // Amount stays the baseline; only the direction (→ type) changed.
        amountMinor: 100,
        direction: DebtDirection.owedToMe,
      ),
    ).called(1),
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'editar con registro cambiando SOLO la fecha de inicio re-sincroniza la '
    'fecha del movimiento en silencio, sin hoja (2b)',
    setUp: () {
      when(() => updateDebt.call(
            any(),
            directionChanged: any(named: 'directionChanged'),
            hasNonOpeningMovements: any(named: 'hasNonOpeningMovements'),
          )).thenAnswer((_) async => Right(buildDebt()));
      when(
        () => updateInitialMovement.call(
          transactionId: any(named: 'transactionId'),
          amountMinor: any(named: 'amountMinor'),
          direction: any(named: 'direction'),
          date: any(named: 'date'),
        ),
      ).thenAnswer((_) async => const Right(unit));
    },
    build: build,
    // Start date moved (2026-01-01 → 2026-03-15); amount and direction stay.
    seed: () => DebtFormState(
      status: DebtFormStatus.ready,
      id: 'd1',
      name: 'Crédito',
      amountMinor: 100,
      openingBaselineMinor: 100,
      startDate: DateTime(2026, 3, 15),
      startDateBaseline: DateTime(2026, 1, 1),
      initialTransactionId: 't-open',
    ),
    act: (cubit) => cubit.submit(),
    expect: () => [
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.saving),
      // No confirmation prompt: moving the registro's date is pure consistency.
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.saved)
          .having((s) => s.prompt, 'prompt', isNull),
    ],
    verify: (_) => verify(
      () => updateInitialMovement.call(
        transactionId: 't-open',
        // Amount stays the baseline; only the date is re-synced.
        amountMinor: 100,
        direction: DebtDirection.iOwe,
        date: DateTime(2026, 3, 15),
      ),
    ).called(1),
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'editar con registro cambiando monto Y fecha: al confirmar la hoja el '
    'movimiento queda con el nuevo monto y la nueva fecha (2b)',
    setUp: () {
      when(() => updateDebt.call(
            any(),
            directionChanged: any(named: 'directionChanged'),
            hasNonOpeningMovements: any(named: 'hasNonOpeningMovements'),
          )).thenAnswer((_) async => Right(buildDebt()));
      when(
        () => updateInitialMovement.call(
          transactionId: any(named: 'transactionId'),
          amountMinor: any(named: 'amountMinor'),
          direction: any(named: 'direction'),
          date: any(named: 'date'),
        ),
      ).thenAnswer((_) async => const Right(unit));
    },
    build: build,
    seed: () => DebtFormState(
      status: DebtFormStatus.ready,
      id: 'd1',
      name: 'Crédito',
      amountMinor: 200,
      openingBaselineMinor: 100,
      startDate: DateTime(2026, 3, 15),
      startDateBaseline: DateTime(2026, 1, 1),
      initialTransactionId: 't-open',
    ),
    act: (cubit) async {
      await cubit.submit();
      await cubit.confirmUpdateRegistro();
    },
    verify: (_) => verify(
      () => updateInitialMovement.call(
        transactionId: 't-open',
        amountMinor: 200,
        direction: DebtDirection.iOwe,
        date: DateTime(2026, 3, 15),
      ),
    ).called(1),
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'editar SIN registro cambiando la fecha no toca ningún movimiento (2b)',
    setUp: () => when(() => updateDebt.call(
          any(),
          directionChanged: any(named: 'directionChanged'),
          hasNonOpeningMovements: any(named: 'hasNonOpeningMovements'),
        )).thenAnswer((_) async => Right(buildDebt())),
    build: build,
    seed: () => DebtFormState(
      status: DebtFormStatus.ready,
      id: 'd1',
      name: 'Crédito',
      amountMinor: 100,
      openingBaselineMinor: 100,
      startDate: DateTime(2026, 3, 15),
      startDateBaseline: DateTime(2026, 1, 1),
    ),
    act: (cubit) => cubit.submit(),
    expect: () => [
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.saving),
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.saved)
          .having((s) => s.prompt, 'prompt', isNull),
    ],
    verify: (_) => verifyNever(
      () => updateInitialMovement.call(
        transactionId: any(named: 'transactionId'),
        amountMinor: any(named: 'amountMinor'),
        direction: any(named: 'direction'),
        date: any(named: 'date'),
      ),
    ),
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'load(null) arranca con startDate = hoy',
    build: build,
    act: (cubit) => cubit.load(null),
    verify: (cubit) {
      final now = DateTime.now();
      final start = cubit.state.startDate;
      expect(start, isNotNull);
      expect(start!.year, now.year);
      expect(start.month, now.month);
      expect(start.day, now.day);
    },
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'createWithOpeningMovement fecha el desembolso en el startDate del form',
    setUp: () => when(
      () => createWithOpening.call(
        draft: any(named: 'draft'),
        accountId: any(named: 'accountId'),
        date: any(named: 'date'),
      ),
    ).thenAnswer((_) async => Right(buildDebt())),
    build: build,
    seed: () => DebtFormState(
      status: DebtFormStatus.ready,
      name: 'Préstamo',
      amountMinor: 500000,
      startDate: DateTime(2025, 6, 15),
      accounts: [account],
      prompt: const DebtChooseRegistroPrompt(),
    ),
    act: (cubit) => cubit.createWithOpeningMovement('a1'),
    verify: (_) => verify(
      () => createWithOpening.call(
        draft: any(named: 'draft'),
        accountId: 'a1',
        date: DateTime(2025, 6, 15),
      ),
    ).called(1),
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'fix 9 (escenario 1): un solo submit() completa el ciclo hasta saved '
    'incluso cuando reasincroniza el movimiento en silencio (antes era '
    'unawaited y el ciclo no terminaba en la primera pulsación)',
    setUp: () {
      when(() => updateDebt.call(
            any(),
            directionChanged: any(named: 'directionChanged'),
            hasNonOpeningMovements: any(named: 'hasNonOpeningMovements'),
          )).thenAnswer((_) async => Right(buildDebt()));
      when(
        () => updateInitialMovement.call(
          transactionId: any(named: 'transactionId'),
          amountMinor: any(named: 'amountMinor'),
          direction: any(named: 'direction'),
        ),
      ).thenAnswer((_) async => const Right(unit));
    },
    build: build,
    seed: () => const DebtFormState(
      status: DebtFormStatus.ready,
      id: 'd1',
      name: 'Crédito',
      direction: DebtDirection.owedToMe,
      directionBaseline: DebtDirection.iOwe,
      amountMinor: 100,
      openingBaselineMinor: 100,
      initialTransactionId: 't-open',
    ),
    // A single, non-awaited-by-the-test act call: bloc_test still awaits it
    // internally, but the assertion that matters is `verify` below finding
    // the resync already happened — the regression was that `submit()`
    // returned/settled before the resync's own state transition landed.
    act: (cubit) => cubit.submit(),
    verify: (cubit) {
      expect(cubit.state.status, DebtFormStatus.saved);
      verify(
        () => updateInitialMovement.call(
          transactionId: 't-open',
          amountMinor: 100,
          direction: DebtDirection.owedToMe,
        ),
      ).called(1);
    },
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'fix 9 (escenario 2): cambiar direction con movimientos más allá de la '
    'apertura queda bloqueado por el dominio, sin abrir la hoja de '
    'felicitación ni tocar el movimiento inicial',
    setUp: () {
      when(() => updateDebt.call(
            any(),
            directionChanged: any(named: 'directionChanged'),
            hasNonOpeningMovements: any(named: 'hasNonOpeningMovements'),
          )).thenAnswer(
        (_) async => const Left(
          ValidationFailure(
            'cannot change direction: this debt already has movements '
            'beyond its opening',
            field: DebtDraft.fieldDirection,
          ),
        ),
      );
    },
    build: build,
    seed: () => const DebtFormState(
      status: DebtFormStatus.ready,
      id: 'd1',
      name: 'Crédito',
      direction: DebtDirection.owedToMe,
      directionBaseline: DebtDirection.iOwe,
      amountMinor: 100,
      openingBaselineMinor: 100,
      hasNonOpeningMovements: true,
    ),
    act: (cubit) => cubit.submit(),
    expect: () => [
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.saving),
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.ready)
          .having((s) => s.failedField, 'failedField', DebtDraft.fieldDirection)
          .having((s) => s.prompt, 'prompt', isNull),
    ],
    verify: (_) {
      verify(() => updateDebt.call(
            any(),
            directionChanged: true,
            hasNonOpeningMovements: true,
          )).called(1);
      verifyNever(
        () => updateInitialMovement.call(
          transactionId: any(named: 'transactionId'),
          amountMinor: any(named: 'amountMinor'),
          direction: any(named: 'direction'),
        ),
      );
    },
  );

  blocTest<DebtFormCubit, DebtFormState>(
    'delete borra lógicamente y llega a deleted',
    setUp: () => when(() => deleteDebt.call('d1'))
        .thenAnswer((_) async => const Right(unit)),
    build: build,
    seed: () => const DebtFormState(status: DebtFormStatus.ready, id: 'd1'),
    act: (cubit) => cubit.delete(),
    expect: () => [
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.saving),
      isA<DebtFormState>()
          .having((s) => s.status, 'status', DebtFormStatus.deleted),
    ],
    verify: (_) => verify(() => deleteDebt.call('d1')).called(1),
  );
}
