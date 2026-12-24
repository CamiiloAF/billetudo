import 'package:billetudo/core/l10n/gen/app_localizations.dart';
import 'package:billetudo/core/theme/app_theme.dart';
import 'package:billetudo/core/utils/money_formatter.dart';
import 'package:billetudo/features/scheduled_payments/presentation/widgets/scheduled_payment_editable_amount_field.dart';
import 'package:billetudo/features/transactions/presentation/widgets/numeric_keypad.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

void main() {
  Widget appWith(Widget child) => MaterialApp(
        theme: AppTheme.light(),
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: SingleChildScrollView(child: child)),
      );

  testWidgets('colapsado por defecto: el teclado calculadora no se muestra',
      (tester) async {
    await tester.pumpWidget(
      appWith(
        ScheduledPaymentEditableAmountField(
          amountMinor: 10000,
          currency: 'COP',
          onChanged: (_) {},
        ),
      ),
    );

    expect(find.byType(NumericKeypad), findsNothing);
  });

  testWidgets(
      'tocar la fila expande el teclado calculadora embebido (nunca un AlertDialog)',
      (tester) async {
    await tester.pumpWidget(
      appWith(
        ScheduledPaymentEditableAmountField(
          amountMinor: 10000,
          currency: 'COP',
          onChanged: (_) {},
        ),
      ),
    );

    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    expect(find.byType(NumericKeypad), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets(
      'teclear un dígito recalcula el monto en centavos (entero) y lo reporta',
      (tester) async {
    int? reported;
    await tester.pumpWidget(
      appWith(
        ScheduledPaymentEditableAmountField(
          amountMinor: 0,
          currency: 'COP',
          onChanged: (value) => reported = value,
        ),
      ),
    );

    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(of: find.byType(NumericKeypad), matching: find.text('5')),
    );
    await tester.pump();

    expect(reported, 500); // $5.00, entero en centavos.
    expect(reported, isA<int>());
  });

  testWidgets(
      'teclear un dígito sobre un monto precargado lo reemplaza, no lo multiplica por 10 (issue #18)',
      (tester) async {
    int? reported;
    await tester.pumpWidget(
      appWith(
        ScheduledPaymentEditableAmountField(
          amountMinor: 10000, // $100.00 precargado, sin tocar todavía.
          currency: 'COP',
          onChanged: (value) => reported = value,
        ),
      ),
    );

    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(of: find.byType(NumericKeypad), matching: find.text('5')),
    );
    await tester.pump();

    // El primer dígito reemplaza el monto precargado ($5.00), nunca lo
    // multiplica por 10 y lo anexa ($1000.05).
    expect(reported, 500);
  });

  testWidgets(
      'el check del teclado evalúa 1.000.000 + 300.000 antes de colapsar (#44)',
      (tester) async {
    final controller = ScheduledPaymentAmountFieldController();
    int? reported;
    await tester.pumpWidget(
      appWith(
        _AmountHost(
          controller: controller,
          onReported: (value) => reported = value,
        ),
      ),
    );

    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();
    await _typeOneMillionPlusThreeHundredThousand(tester);

    await tester.tap(find.byType(KeypadConfirmKey));
    await tester.pumpAndSettle();

    expect(reported, 130000000);
    expect(find.byType(NumericKeypad), findsNothing);
  });

  testWidgets(
      'el chevron que colapsa el monto evalúa la operación pendiente (#44)',
      (tester) async {
    final controller = ScheduledPaymentAmountFieldController();
    int? reported;
    await tester.pumpWidget(
      appWith(
        _AmountHost(
          controller: controller,
          onReported: (value) => reported = value,
        ),
      ),
    );

    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();
    await _typeOneMillionPlusThreeHundredThousand(tester);

    await tester.tap(find.byIcon(LucideIcons.chevronDown).first);
    await tester.pumpAndSettle();

    expect(reported, 130000000);
    expect(find.byType(NumericKeypad), findsNothing);
  });

  testWidgets(
      'el padre puede liquidar la operación antes de su propio Confirmar (#44)',
      (tester) async {
    final controller = ScheduledPaymentAmountFieldController();
    int? reported;
    await tester.pumpWidget(
      appWith(
        _AmountHost(
          controller: controller,
          onReported: (value) => reported = value,
        ),
      ),
    );

    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();
    await _typeOneMillionPlusThreeHundredThousand(tester);

    controller.settlePendingOperation();
    await tester.pump();

    expect(reported, 130000000);
    // Settling is not a collapse: the parent decides what happens next.
    expect(find.byType(NumericKeypad), findsOneWidget);
  });

  testWidgets(
      'en COP, teclear 555,+6 conserva los centavos y no colapsa el teclado (#44)',
      (tester) async {
    final controller = ScheduledPaymentAmountFieldController();
    int? reported;
    await tester.pumpWidget(
      appWith(
        _AmountHost(
          controller: controller,
          onReported: (value) => reported = value,
          roundTripThroughState: true,
        ),
      ),
    );

    await tester.tap(find.byType(InkWell).first);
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

    await tapDigit(5);
    await tapDigit(5);
    await tapDigit(5);
    await tester.tap(
      find.descendant(
        of: find.byType(NumericKeypad),
        matching: find.text('.'),
      ),
    );
    await tester.pump();
    await tapDigit(6);
    await tester.pumpAndSettle();

    expect(reported, 55560);
    expect(find.byType(NumericKeypad), findsOneWidget);
    expect(find.text(r'$555,6'), findsOneWidget);
  });
}

/// Letting the parent hold the controller mirrors the real form: the keypad
/// buffer is local to the field, while a header Save/Confirmar button lives
/// above it.
class _AmountHost extends StatefulWidget {
  const _AmountHost({
    required this.controller,
    required this.onReported,
    this.roundTripThroughState = false,
  });

  final ScheduledPaymentAmountFieldController controller;
  final ValueChanged<int> onReported;
  final bool roundTripThroughState;

  @override
  State<_AmountHost> createState() => _AmountHostState();
}

class _AmountHostState extends State<_AmountHost> {
  int amountMinor = 0;

  void _onChanged(int next) {
    widget.onReported(next);
    if (widget.roundTripThroughState) {
      // Mirror ScheduledPaymentFormCubit.amountChanged's COP round-trip.
      final text = const MoneyFormatter().formatAmount(
        next,
        decimalDigits: MoneyFormatter.displayDecimals(next, 'COP'),
      );
      setState(() => amountMinor = MoneyFormatter.parseMinor(text) ?? 0);
    } else {
      setState(() => amountMinor = next);
    }
  }

  @override
  Widget build(BuildContext context) => ScheduledPaymentEditableAmountField(
        amountMinor: amountMinor,
        currency: 'COP',
        controller: widget.controller,
        onChanged: _onChanged,
      );
}

Future<void> _typeOneMillionPlusThreeHundredThousand(
    WidgetTester tester) async {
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
}
