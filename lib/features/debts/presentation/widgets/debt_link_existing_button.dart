import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/l10n/gen/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';

/// The "¿Ya lo registraste? Enlaza un movimiento" link (`olYUm`): a `link-2`
/// glyph + the prompt, opening Movimientos in link mode to attribute an
/// existing movement instead of creating a new one.
///
/// Lives on its own (public, in `presentation/widgets/`) because it is no
/// longer exclusive to Registrar abono: the Crear deuda form's opening-record
/// row (`GgyW7`) reuses it. That row sits on `$background`, where
/// `$primary-on-soft` falls under AA (4.41:1), so the form overrides
/// [foregroundColor] with `$primary-on-soft-strong` (6.03:1) and the larger
/// glyph/label/tap target of the frame; the abono sheet keeps the defaults
/// (`olYUm`).
class DebtLinkExistingButton extends StatelessWidget {
  const DebtLinkExistingButton({
    required this.onTap,
    this.foregroundColor,
    this.iconSize = 15,
    this.fontSize = 13,
    this.minimumHeight = 44,
    this.horizontalPadding = 12,
    this.verticalPadding = 6,
    super.key,
  });

  final VoidCallback onTap;

  /// Defaults to `$primary-on-soft` (on the sheet's surface).
  final Color? foregroundColor;

  final double iconSize;
  final double fontSize;
  final double minimumHeight;
  final double horizontalPadding;
  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final foreground = foregroundColor ?? colors.primaryOnSoft;
    return TextButton.icon(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: foreground,
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding,
        ),
        minimumSize: Size(0, minimumHeight),
      ),
      icon: Icon(LucideIcons.link2, size: iconSize, color: foreground),
      label: Text(
        l10n.debtPaymentLinkExisting,
        style: theme.textTheme.labelLarge?.copyWith(
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          color: foreground,
        ),
      ),
    );
  }
}
