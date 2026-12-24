import 'package:billetudo/features/debts/domain/entities/debt.dart';
import 'package:billetudo/features/debts/domain/entities/debt_draft.dart';
import 'package:billetudo/features/debts/presentation/cubit/debt_form_cubit.dart';
import 'package:billetudo/features/debts/presentation/cubit/debt_form_state.dart';
import 'package:billetudo/features/debts/presentation/cubit/debt_opening_link_selection.dart';
import 'package:billetudo/features/debts/presentation/pages/debt_form_page.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../support/golden_helpers.dart';

class MockDebtFormCubit extends MockCubit<DebtFormState>
    implements DebtFormCubit {}

/// Crear / editar deuda (`dUryC`, variante B "monto héroe", HU-01/HU-05): the
/// opening-balance héroe, the direction toggle, name/counterparty/vencimiento,
/// and the interest card with its Manual/Automático accrual mode. Editing
/// prefills every field and reveals the "Eliminar deuda" link.
///
/// States captured: create (empty, now with the "link an existing movement"
/// row), create with an already-linked movement (the read-only hero + the
/// linked band, `T0kMm`), edit (prefilled with an automatic rate, showing the
/// delete link and — deliberately — neither the row nor the band), the
/// name-required validation error, the amount error and the due-date error.
/// Each in light and dark.
void main() {
  late MockDebtFormCubit cubit;

  DebtOpeningLinkSelection linkedSelection({
    String? note = 'Sueldo',
    String? categoryName = 'Salario',
  }) =>
      DebtOpeningLinkSelection(
        transactionId: 't-mov',
        amountMinor: 75000000,
        date: DateTime(2026, 3, 10),
        note: note,
        categoryName: categoryName,
      );

  setUpAll(() async {
    disableGoogleFontsRuntimeFetching();
    await loadMaterialIconsFont();
  });

  setUp(() {
    cubit = MockDebtFormCubit();
    when(() => cubit.stream)
        .thenAnswer((_) => const Stream<DebtFormState>.empty());
  });

  Future<void> golden(
    WidgetTester tester,
    DebtFormState state,
    String name, {
    required Brightness brightness,
  }) async {
    when(() => cubit.state).thenReturn(state);
    await pumpGolden(
      tester,
      BlocProvider<DebtFormCubit>.value(
        value: cubit,
        child: const DebtFormPage(),
      ),
      brightness: brightness,
      size: tallGoldenPhoneSize(height: 1500),
    );
    await expectLater(
      find.byType(DebtFormPage),
      matchesGoldenFile('goldens/debt_form_page_$name.png'),
    );
  }

  for (final brightness in Brightness.values) {
    final suffix = brightness == Brightness.light ? 'light' : 'dark';

    testWidgets('crear: vacío ($suffix)', (tester) async {
      await golden(
        tester,
        DebtFormState(
          status: DebtFormStatus.ready,
          startDate: DateTime(2026, 7, 5),
        ),
        'create_$suffix',
        brightness: brightness,
      );
    });

    // Create with an already-linked movement (`T0kMm`): the héroe is a
    // read-only display of the movement's amount and the band replaces the
    // "link an existing movement" row.
    testWidgets('crear: con movimiento enlazado ($suffix)', (tester) async {
      await golden(
        tester,
        DebtFormState(
          status: DebtFormStatus.ready,
          direction: DebtDirection.iOwe,
          amountMinor: 75000000,
          amountBeforeLinkMinor: 500000,
          name: 'Préstamo a Andrés',
          startDate: DateTime(2026, 7, 5),
          linkedOpeningMovement: linkedSelection(),
        ),
        'create_linked_$suffix',
        brightness: brightness,
      );
    });

    // Same linked state for "Me deben", so the band/read-only hero are
    // verified in both directions.
    testWidgets('crear: con movimiento enlazado, "Me deben" ($suffix)',
        (tester) async {
      await golden(
        tester,
        DebtFormState(
          status: DebtFormStatus.ready,
          direction: DebtDirection.owedToMe,
          directionBaseline: DebtDirection.owedToMe,
          amountMinor: 90000000,
          amountBeforeLinkMinor: 700000,
          name: 'Le presté a Andrés',
          counterparty: 'Andrés',
          startDate: DateTime(2026, 7, 5),
          linkedOpeningMovement: linkedSelection(
            note: 'Préstamo a Andrés',
            categoryName: 'Otros gastos',
          ),
        ),
        'create_linked_owed_to_me_$suffix',
        brightness: brightness,
      );
    });

    testWidgets('editar: prellenado con tasa automática ($suffix)',
        (tester) async {
      await golden(
        tester,
        DebtFormState(
          status: DebtFormStatus.ready,
          id: 'd1',
          direction: DebtDirection.iOwe,
          directionBaseline: DebtDirection.iOwe,
          amountMinor: 4200000000,
          name: 'Crédito vehicular',
          counterparty: 'Banco de Bogotá',
          startDate: DateTime(2026, 7, 5),
          rateText: '24',
          accrualMode: DebtAccrualMode.auto,
        ),
        'edit_$suffix',
        brightness: brightness,
      );
    });

    // Direction "Me deben" (`B36jV`/`pn5Qx`): the same form, but the
    // counterparty field is labelled "Me debe" (vs. "Le debo a" for "Yo debo"),
    // verifying the directional copy flips with the toggle.
    testWidgets('crear: dirección "Me deben" (label "Me debe") ($suffix)',
        (tester) async {
      await golden(
        tester,
        DebtFormState(
          status: DebtFormStatus.ready,
          direction: DebtDirection.owedToMe,
          directionBaseline: DebtDirection.owedToMe,
          amountMinor: 40000000,
          name: 'Le presté a Andrés',
          counterparty: 'Andrés',
          startDate: DateTime(2026, 7, 5),
        ),
        'create_owed_to_me_$suffix',
        brightness: brightness,
      );
    });

    testWidgets('crear: error de nombre requerido ($suffix)', (tester) async {
      await golden(
        tester,
        DebtFormState(
          status: DebtFormStatus.ready,
          amountMinor: 500000,
          startDate: DateTime(2026, 7, 5),
          failedField: DebtDraft.fieldName,
        ),
        'name_error_$suffix',
        brightness: brightness,
      );
    });

    testWidgets('crear: error de saldo en 0 ($suffix)', (tester) async {
      await golden(
        tester,
        DebtFormState(
          status: DebtFormStatus.ready,
          name: 'Préstamo',
          startDate: DateTime(2026, 7, 5),
          failedField: DebtDraft.fieldPrincipalMinor,
        ),
        'amount_error_$suffix',
        brightness: brightness,
      );
    });

    testWidgets('crear: error de vencimiento anterior al inicio ($suffix)',
        (tester) async {
      await golden(
        tester,
        DebtFormState(
          status: DebtFormStatus.ready,
          name: 'Préstamo',
          amountMinor: 500000,
          startDate: DateTime(2026, 7, 5),
          dueDate: DateTime(2026, 7, 1),
          failedField: DebtDraft.fieldDueDate,
        ),
        'due_date_error_$suffix',
        brightness: brightness,
      );
    });
  }
}
