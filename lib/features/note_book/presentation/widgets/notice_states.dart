import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notic_board_app/util/app_theme/app_theme.dart';
import 'package:shimmer/shimmer.dart';

class NoticeLoadingState extends StatelessWidget {
  const NoticeLoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    final noticeColors = NoticeColors.of(context);
    return Shimmer.fromColors(
      baseColor: noticeColors.skeletonBase,
      highlightColor: noticeColors.skeletonHighlight,
      child: Column(
        children: [
          for (var i = 0; i < 5; i++)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.md),
              child: Row(
                children: [
                  _block(width: 56, height: 56, radius: 14),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _block(width: double.infinity, height: 13, radius: 7),
                        const SizedBox(height: AppSpacing.sm),
                        _block(width: 120, height: 13, radius: 7),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  /// Shimmer paints over the blocks, so their own colour is never seen.
  Widget _block({
    required double width,
    required double height,
    required double radius,
  }) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(radius),
    ),
  );
}

class NoticeEmptyState extends StatelessWidget {
  const NoticeEmptyState({super.key});

  @override
  Widget build(BuildContext context) => _MessageState(
    icon: Icons.campaign_rounded,
    iconBackground: Theme.of(context).colorScheme.primaryContainer,
    title: context.tr('empty.title'),
    message: context.tr('empty.message'),
  );
}

class NoticeErrorState extends StatelessWidget {
  const NoticeErrorState({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => _MessageState(
    icon: Icons.warning_amber_rounded,
    iconBackground: Theme.of(context).colorScheme.errorContainer,
    title: context.tr('error.title'),
    message: context.tr('error.message'),
    action: FilledButton(onPressed: onRetry, child: Text(context.tr('retry'))),
  );
}

/// Full-height icon, title and message, shared by the empty and error states.
class _MessageState extends StatelessWidget {
  const _MessageState({
    required this.icon,
    required this.iconBackground,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final Color iconBackground;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: MediaQuery.sizeOf(context).height - 150,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 260),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 94,
                height: 94,
                decoration: BoxDecoration(
                  color: iconBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: colors.onSurfaceVariant, size: 42),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(title, textAlign: TextAlign.center, style: text.titleLarge),
              const SizedBox(height: AppSpacing.xs),
              Text(
                message,
                textAlign: TextAlign.center,
                style: text.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
              ),
              if (action != null) ...[
                const SizedBox(height: AppSpacing.md),
                action!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class NoticeCaughtUpState extends StatelessWidget {
  const NoticeCaughtUpState({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(top: 64),
      child: Column(
        children: [
          Icon(Icons.done_all_rounded, color: colors.primary, size: 42),
          const SizedBox(height: AppSpacing.md),
          Text(context.tr('caught_up.title'), style: text.titleLarge),
          const SizedBox(height: AppSpacing.xs),
          Text(
            context.tr('caught_up.message'),
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
