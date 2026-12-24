import 'package:billetudo/core/l10n/gen/app_localizations.dart';
import 'package:billetudo/core/theme/app_theme.dart';
import 'package:billetudo/features/debts/presentation/widgets/debt_opening_linked_movement_band.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// The linked opening movement band (`T0kMm`): a fixed-height summary of the
/// movement that will become a new debt's opening record, with the "Cambiar"
/// and remove actions. All copy arrives resolved from the page, so this test
/// only checks what the widget renders and reports back.
void main() {
  Future<void> pump(
    WidgetTester tester, {
    required String title,
    required String subtitle,
    VoidCallback? onChange,
    VoidCallback? onRemove,
    TextScaler textScaler = TextScaler.noScaling,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: textScaler),
          child: child!,
        ),
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 350,
              child: DebtOpeningLinkedMovementBand(
                title: title,
                subtitle: subtitle,
                onChange: onChange ?? () {},
                onRemove: onRemove ?? () {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('muestra el título, el subtítulo y la acción "Cambiar"',
      (tester) async {
    await pump(
      tester,
      title: 'Sueldo',
      subtitle: '10 mar · Salario',
    );

    expect(find.text('Sueldo'), findsOneWidget);
    expect(find.text('10 mar · Salario'), findsOneWidget);
    expect(find.text('Cambiar'), findsOneWidget);
    expect(find.byTooltip('Quitar enlace'), findsOneWidget);
  });

  testWidgets('Cumple la altura mínima de 68 y trunca los textos largos',
      (tester) async {
    await pump(
      tester,
      title: 'Un préstamo con un nombre larguísimo que no cabe en la banda',
      subtitle: '10 mar · Una categoría igual de larga que tampoco cabe acá',
    );

    expect(
      tester.getSize(find.byType(DebtOpeningLinkedMovementBand)).height,
      greaterThanOrEqualTo(68),
    );

    final title = tester.widget<Text>(
      find.text(
        'Un préstamo con un nombre larguísimo que no cabe en la banda',
      ),
    );
    expect(title.maxLines, 1);
    expect(title.overflow, TextOverflow.ellipsis);

    final subtitle = tester.widget<Text>(
      find.text(
        '10 mar · Una categoría igual de larga que tampoco cabe acá',
      ),
    );
    expect(subtitle.maxLines, 1);
    expect(subtitle.overflow, TextOverflow.ellipsis);
  });

  // `minHeight` instead of a fixed `height`: a larger text scale must grow the
  // band rather than clip the subtitle/actions.
  testWidgets('Con texto grande crece por encima de 68 sin desbordar',
      (tester) async {
    await pump(
      tester,
      title: 'Sueldo',
      subtitle: '10 mar 2026 · Salario',
      textScaler: const TextScaler.linear(2),
    );

    expect(
      tester.getSize(find.byType(DebtOpeningLinkedMovementBand)).height,
      greaterThan(68),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('"Cambiar" y "×" disparan sus callbacks una sola vez',
      (tester) async {
    var changes = 0;
    var removes = 0;
    await pump(
      tester,
      title: 'Sueldo',
      subtitle: '10 mar',
      onChange: () => changes++,
      onRemove: () => removes++,
    );

    await tester.tap(find.text('Cambiar'));
    await tester.pump();
    expect(changes, 1);
    expect(removes, 0);

    await tester.tap(find.byTooltip('Quitar enlace'));
    await tester.pump();
    expect(changes, 1);
    expect(removes, 1);
  });
}
