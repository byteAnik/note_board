import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notic_board_app/util/app_theme/app_theme.dart';

import '../controller/notice_controller.dart';
import '../../domain/model/notice_model.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filter_chip.dart';
import '../widgets/notice_menu.dart';
import '../widgets/notice_states.dart';

class NoteBookScreen extends ConsumerWidget {
  const NoteBookScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(noticeControllerProvider.notifier);
    final notices = ref.watch(noticeControllerProvider);
    final filter = ref.watch(noticeFilterProvider);
    final openedId = ref.watch(openedNoticeIdProvider);
    final visibleNotices = controller.visibleNotices(
      filter,
      openedId: openedId,
    );

    Future<void> markRead(NoticeModel notice) async {
      final success = await controller.markRead(notice.id);
      if (!success && context.mounted) {
        _showSaveError(context, () => markRead(notice));
      }
    }

    Future<void> markAllRead() async {
      final success = await controller.markAllRead();
      if (!success && context.mounted) _showSaveError(context, markAllRead);
    }

    return Scaffold(
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        // There is no AppBar to keep the status bar icons readable.
        value: Theme.of(context).brightness == Brightness.dark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: controller.getNotices,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              children: [
                _buildHeader(
                  context,
                  notices.value?.isNotEmpty ?? false,
                  markAllRead,
                ),
                if (notices.isLoading)
                  const NoticeLoadingState()
                else if (notices.hasError)
                  NoticeErrorState(onRetry: controller.getNotices)
                else if (notices.requireValue.isEmpty)
                  const NoticeEmptyState()
                else ...[
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      _buildFilter(ref, 'all', context.tr('filter.all')),
                      _buildFilter(
                        ref,
                        'unread',
                        context.tr('filter.unread'),
                        count: controller.unreadCount,
                      ),
                      _buildFilter(ref, 'exams', context.tr('category.exams')),
                      _buildFilter(
                        ref,
                        'classes',
                        context.tr('category.classes'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (visibleNotices.isEmpty)
                    const NoticeCaughtUpState()
                  else
                    ...visibleNotices.map(
                      (notice) => NoticeCard(
                        notice: notice,
                        expanded: openedId == notice.id,
                        saving: controller.savingIds.contains(notice.id),
                        onTap: () {
                          final opened = ref.read(
                            openedNoticeIdProvider.notifier,
                          );
                          if (openedId == notice.id) {
                            opened.close();
                          } else {
                            opened.open(notice.id);
                            if (!notice.isRead) markRead(notice);
                          }
                        },
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    bool hasNotices,
    VoidCallback onMarkAllRead,
  ) {
    return Row(
      children: [
        Expanded(
          child: Text(
            context.tr('notices'),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        if (hasNotices)
          TextButton(
            onPressed: onMarkAllRead,
            child: Text(context.tr('mark_all_read')),
          ),
        const NoticeMenu(),
      ],
    );
  }

  Widget _buildFilter(
    WidgetRef ref,
    String filter,
    String label, {
    int? count,
  }) {
    final selected = ref.watch(noticeFilterProvider) == filter;
    return NoticeFilterChip(
      label: label,
      count: count,
      selected: selected,
      onSelected: (_) {
        ref.read(openedNoticeIdProvider.notifier).close();
        ref.read(noticeFilterProvider.notifier).select(filter);
      },
    );
  }

  void _showSaveError(BuildContext context, VoidCallback onRetry) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(context.tr('error.save')),
          action: SnackBarAction(
            label: context.tr('retry'),
            onPressed: onRetry,
          ),
        ),
      );
  }
}
