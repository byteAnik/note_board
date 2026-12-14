import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notic_board_app/util/app_theme/app_theme.dart';

import '../../domain/model/notice_model.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    required this.notice,
    required this.expanded,
    required this.saving,
    required this.onTap,
    super.key,
  });

  final NoticeModel notice;
  final bool expanded;
  final bool saving;
  final VoidCallback onTap;

  static const double _iconSize = 40;

  IconData get _icon => switch (notice.category) {
    'exams' => Icons.campaign_rounded,
    'classes' => Icons.videocam_rounded,
    _ => Icons.description_rounded,
  };

  /// '16:00:01' -> '4:00 PM'
  String _time(String languageCode) {
    final time = DateFormat.Hms('en_US').tryParse(notice.publishedAt);
    return time == null
        ? notice.publishedAt
        : DateFormat.jm(languageCode).format(time);
  }

  String _category(BuildContext context) => switch (notice.category) {
    'exams' ||
    'classes' ||
    'general' => context.tr('category.${notice.category}'),
    // A category the app does not know yet.
    _ => notice.category,
  };

  @override
  Widget build(BuildContext context) {
    final languageCode = context.locale.languageCode;
    final colors = Theme.of(context).colorScheme;
    final noticeColors = NoticeColors.of(context);
    final text = Theme.of(context).textTheme;
    final faded = notice.isRead && !expanded;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        margin: const EdgeInsets.only(top: AppSpacing.sm),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          border: Border.all(color: colors.outlineVariant, width: 1.5),
          borderRadius: BorderRadius.circular(17),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: _iconSize,
                  height: _iconSize,
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(_icon, color: colors.primary, size: 22),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        notice.title(languageCode),
                        style:
                            (notice.isRead ? text.titleSmall : text.titleMedium)
                                ?.copyWith(
                                  color: faded ? noticeColors.readTitle : null,
                                ),
                      ),
                      const SizedBox(height: AppSpacing.xs / 2),
                      Text(
                        '${_time(languageCode)} · ${_category(context)}',
                        style: text.bodySmall?.copyWith(
                          color: faded
                              ? noticeColors.readMeta
                              : colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (!notice.isRead)
                  Padding(
                    padding: const EdgeInsets.only(left: AppSpacing.sm),
                    child: Text(
                      context.tr('new'),
                      style: text.labelLarge?.copyWith(color: colors.primary),
                    ),
                  ),
                if (saving)
                  const SizedBox(
                    width: 15,
                    height: 15,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
              ],
            ),
            if (expanded)
              Padding(
                padding: const EdgeInsets.only(
                  left: _iconSize + AppSpacing.md,
                  top: AppSpacing.sm,
                ),
                child: Text(
                  notice.body(languageCode),
                  style: text.bodyMedium?.copyWith(color: noticeColors.body),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
