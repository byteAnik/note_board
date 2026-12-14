import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notic_board_app/features/note_book/data/mock/mock_notice_api.dart';
import 'package:notic_board_app/core/storage/shared_preferences_provider.dart';
import 'package:notic_board_app/features/note_book/presentation/controller/notice_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late bool online;

  setUp(() {
    online = true;
    SharedPreferences.setMockInitialValues({});
  });

  /// A new container is a new app launch; SharedPreferences carries over.
  Future<ProviderContainer> launch() async {
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        mockNoticeApiProvider.overrideWithValue(
          MockNoticeApi(
            sharedPreferences: prefs,
            loadDelay: const Duration(milliseconds: 20),
            saveDelay: const Duration(milliseconds: 20),
            isOnline: () async => online,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    expect(container.read(noticeControllerProvider).isLoading, isTrue);
    await container.read(noticeControllerProvider.notifier).getNotices();
    return container;
  }

  NoticeController controllerOf(ProviderContainer c) =>
      c.read(noticeControllerProvider.notifier);

  bool isRead(ProviderContainer c, String id) => c
      .read(noticeControllerProvider)
      .requireValue
      .firstWhere((n) => n.id == id)
      .isRead;

  test('loads 12 notices from the mock api', () async {
    final c = await launch();
    expect(c.read(noticeControllerProvider).requireValue, hasLength(12));
    expect(controllerOf(c).unreadCount, 5);
  });

  test('filter=unread returns only unread notices', () async {
    final c = await launch();
    final response = await c
        .read(getNotesRepoProvider)
        .getNotices(unreadOnly: true);
    final notices = response.response!.data['notices'] as List;
    expect(notices, hasLength(5));
    expect(notices.every((n) => n['is_read'] == false), isTrue);
  });

  test('marks read at once and keeps it after refresh and restart', () async {
    final c = await launch();
    final save = controllerOf(c).markRead('n_001');
    expect(isRead(c, 'n_001'), isTrue);
    expect(controllerOf(c).unreadCount, 4);
    expect(await controllerOf(c).markRead('n_001'), isTrue, reason: 'retap');
    expect(await save, isTrue);

    await controllerOf(c).getNotices();
    expect(isRead(c, 'n_001'), isTrue);
    expect(isRead(await launch(), 'n_001'), isTrue);
  });

  test('a failed save rolls back, and retry works', () async {
    final c = await launch();
    controllerOf(c).failNextSaveForDebug();
    expect(await controllerOf(c).markRead('n_001'), isFalse);
    expect(isRead(c, 'n_001'), isFalse);
    expect(await controllerOf(c).markRead('n_001'), isTrue);
    expect(isRead(c, 'n_001'), isTrue);
  });

  test('a failed mark all read restores only the unread ones', () async {
    final c = await launch();
    controllerOf(c).failNextSaveForDebug();
    final save = controllerOf(c).markAllRead();
    expect(controllerOf(c).unreadCount, 0);
    expect(await save, isFalse);
    expect(controllerOf(c).unreadCount, 5);
    expect(isRead(c, 'n_002'), isTrue);

    expect(await controllerOf(c).markAllRead(), isTrue);
    expect(controllerOf(await launch()).unreadCount, 0);
  });

  test('a refresh does not undo a save still in flight', () async {
    final c = await launch();
    final refresh = controllerOf(c).getNotices();
    await Future<void>.delayed(const Duration(milliseconds: 10));
    final save = controllerOf(c).markRead('n_001');
    await refresh;
    expect(isRead(c, 'n_001'), isTrue);
    await save;
    expect(isRead(c, 'n_001'), isTrue);
  });

  test('offline shows an error, and retry works after reconnecting', () async {
    online = false;
    final c = await launch();
    expect(c.read(noticeControllerProvider).hasError, isTrue);
    online = true;
    await controllerOf(c).getNotices();
    expect(c.read(noticeControllerProvider).requireValue, hasLength(12));
  });
}
