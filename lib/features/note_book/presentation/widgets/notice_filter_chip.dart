import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notic_board_app/util/app_theme/app_theme.dart';

class NoticeFilterChip extends StatelessWidget {
  const NoticeFilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
    this.count,
    super.key,
  });

  final String label;
  final bool selected;
  final int? count;
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final count = this.count ?? 0;
    return ChoiceChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label),
          if (count > 0) ...[
            const SizedBox(width: AppSpacing.xs),
            Text(
              NumberFormat.decimalPattern(
                context.locale.languageCode,
              ).format(count),
              style: text.labelSmall?.copyWith(
                color: selected ? colors.onPrimary : colors.primary,
              ),
            ),
          ],
        ],
      ),
      selected: selected,
      onSelected: onSelected,
      showCheckmark: false,
      labelStyle: selected
          ? text.labelLarge?.copyWith(color: colors.onPrimary)
          : text.labelMedium?.copyWith(color: colors.onSurfaceVariant),
      backgroundColor: colors.surface,
      selectedColor: colors.primary,
      side: BorderSide(
        color: selected ? colors.primary : colors.outline,
        width: 1.4,
      ),
      shape: const StadiumBorder(),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs / 2),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
    );
  }
}
