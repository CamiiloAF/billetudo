import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/l10n/gen/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

/// The linked opening movement band of the create-debt form (`T0kMm`): a
/// `$primary-soft` card that replaces the "¿Ya lo registraste? Enlaza un
/// movimiento" row once the debt's opening record is an existing movement.
///
/// It is presentation only: [title] and [subtitle] arrive already resolved by
/// the page (movement note/category fallback, date, and the category when the
/// note is what labels the row), and [onChange]/[onRemove] are the form's own
/// callbacks. No business logic, so the summary stays a pure value object.
///
/// The 68px minimum height is the design's (`J3kpGS`): the 44px controls plus
/// 12px vertical padding land exactly on it, while the `minHeight` (instead of
/// a fixed `height`) lets a taller text scale grow the band instead of
/// clipping. Both texts are single-line + ellipsis because a long note/category
/// must not grow the band on its own (Pencil does not render ellipsis, so the
/// frame cannot show that case).
class DebtOpeningLinkedMovementBand extends StatelessWidget {
  const DebtOpeningLinkedMovementBand({
    required this.title,
    required this.subtitle,
    required this.onChange,
    required this.onRemove,
    super.key,
  });

  /// The movement's label: its note, else its category name, else the
  /// localized "Movimiento" fallback (resolved by the page).
  final String title;

  /// The secondary line: the movement's date, plus its category name when
  /// [title] came from the note.
  final String subtitle;

  /// Reopens the movement picker to replace the linked movement.
  final VoidCallback onChange;

  /// Removes the link and restores the opening figure the user had typed.
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    final titleStyle = theme.textTheme.labelLarge?.copyWith(
      color: colors.primaryOnSoftStrong,
      fontSize: 14,
      fontWeight: FontWeight.w600,
    );
    final subtitleStyle = theme.textTheme.bodySmall?.copyWith(
      color: colors.textSecondary,
      fontSize: 12,
      fontWeight: FontWeight.w500,
    );
    final actionStyle = theme.textTheme.labelLarge?.copyWith(
      color: colors.primaryOnSoftStrong,
      fontSize: 14,
      fontWeight: FontWeight.w600,
    );

    return Container(
      constraints: const BoxConstraints(minHeight: 68),
      decoration: BoxDecoration(
        color: colors.primarySoft,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Icon(LucideIcons.link2, size: 18, color: colors.primaryOnSoft),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: titleStyle,
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: subtitleStyle,
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          TextButton(
            onPressed: onChange,
            style: TextButton.styleFrom(
              foregroundColor: colors.primaryOnSoftStrong,
              // 44x44 hit area inside the 68px band (12px vertical padding
              // above and below), the same target as the "×" below it.
              minimumSize: const Size(44, 44),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(l10n.debtOpeningChange, style: actionStyle),
          ),
          // Remove is destructive in effect (it drops the link) but not an
          // alarm: the design keeps it on the same `$primary-on-soft-strong`
          // as "Cambiar", with a 44x44 tap target for accessibility.
          IconButton(
            onPressed: onRemove,
            tooltip: l10n.debtOpeningRemoveLink,
            icon: Icon(
              LucideIcons.x,
              size: 18,
              color: colors.primaryOnSoftStrong,
            ),
            constraints: const BoxConstraints.tightFor(width: 44, height: 44),
            padding: EdgeInsets.zero,
            splashRadius: 22,
          ),
        ],
      ),
    );
  }
}
