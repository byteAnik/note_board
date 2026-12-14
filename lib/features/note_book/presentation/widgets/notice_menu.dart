import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notic_board_app/util/app_theme/theme_mode_controller.dart';

import '../controller/notice_controller.dart';

/// Language and theme switches, plus the debug switches from the brief.
class NoticeMenu extends ConsumerWidget {
  const NoticeMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(noticeControllerProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isBangla = context.locale.languageCode == 'bn';

    PopupMenuItem<void> item(String key, VoidCallback onTap) =>
        PopupMenuItem<void>(onTap: onTap, child: Text(context.tr(key)));

    return PopupMenuButton<void>(
      tooltip: context.tr('menu.more'),
      icon: const Icon(Icons.more_vert),
      itemBuilder: (_) => [
        item(
          'menu.switch_language',
          () => context.setLocale(Locale(isBangla ? 'en' : 'bn')),
        ),
        item(
          isDark ? 'menu.light_mode' : 'menu.dark_mode',
          () => ref
              .read(themeModeControllerProvider.notifier)
              .setMode(isDark ? ThemeMode.light : ThemeMode.dark),
        ),
        const PopupMenuDivider(),
        item('menu.fail_next_save', controller.failNextSaveForDebug),
        item('menu.fail_next_load', controller.failNextLoadForDebug),
        item('menu.show_empty', controller.clearNotices),
      ],
    );
  }
}
