import 'dart:async';

import 'package:dio/dio.dart';
import 'package:notic_board_app/core/base_response/api_response.dart';
import 'package:notic_board_app/core/network/remote/dio/dio_client.dart';
import 'package:notic_board_app/core/network/remote/dio/logging_interceptor.dart';
import 'package:notic_board_app/core/storage/shared_preferences_provider.dart';
import 'package:notic_board_app/util/app_constants/app_constants.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/mock/mock_notice_api.dart';
import '../../data/repository/get_notes_repo.dart';
import '../../domain/model/notice_model.dart';

part 'notice_controller.g.dart';

@Riverpod(keepAlive: true)
MockNoticeApi mockNoticeApi(Ref ref) =>
    MockNoticeApi(sharedPreferences: ref.watch(sharedPreferencesProvider));

@Riverpod(keepAlive: true)
GetNotesRepo getNotesRepo(Ref ref) {
  final dio = Dio()..httpClientAdapter = ref.watch(mockNoticeApiProvider);
  return GetNotesRepo(
    dioClient: DioClient(
      AppConstants.mockBaseUrl,
      dio,
      loggingInterceptor: LoggingInterceptor(),
      sharedPreferences: ref.watch(sharedPreferencesProvider),
    ),
  );
}

/// 'all', 'unread' or a category name from the API.
@Riverpod(keepAlive: true)
class NoticeFilter extends _$NoticeFilter {
  @override
  String build() => 'all';

  void select(String filter) => state = filter;
}

@Riverpod(keepAlive: true)
class OpenedNoticeId extends _$OpenedNoticeId {
  @override
  String? build() => null;

  void open(String id) => state = id;

  void close() => state = null;
}

/// Holds an [AsyncValue] itself instead of using an async `build`, because
/// the optimistic updates and rollbacks need to set the list directly.
@Riverpod(keepAlive: true)
class NoticeController extends _$NoticeController {
  @override
  AsyncValue<List<NoticeModel>> build() {
    unawaited(Future.microtask(getNotices));
    return const AsyncLoading();
  }

  GetNotesRepo get _repo => ref.read(getNotesRepoProvider);

  /// Notices whose read flag is being saved.
  final Set<String> savingIds = {};

  Future<void>? _loading;

  List<NoticeModel> get _notices => state.value ?? const [];

  int get unreadCount => _notices.where((notice) => !notice.isRead).length;

  /// [openedId] stays in the unread list after it is marked read, so the
  /// notice does not vanish while the student is reading it.
  List<NoticeModel> visibleNotices(String filter, {String? openedId}) =>
      _notices.where((notice) {
        if (filter == 'all') return true;
        if (filter == 'unread') return !notice.isRead || notice.id == openedId;
        return notice.category == filter;
      }).toList();

  /// First load, Retry and pull to refresh. Calls made while one is running
  /// share its result. The list stays on screen during a refresh.
  Future<void> getNotices() =>
      _loading ??= _getNotices().whenComplete(() => _loading = null);

  Future<void> _getNotices() async {
    if (!state.hasValue || state.hasError) state = const AsyncLoading();

    final apiResponse = await _repo.getNotices();
    if (!ref.mounted) return;

    if (apiResponse.response?.statusCode != 200) {
      state = AsyncError(apiResponse.message.toString(), StackTrace.current);
      return;
    }
    try {
      final data = NoticeListModel.fromJson(apiResponse.response!.data);
      state = AsyncData([
        for (final notice in data.notices)
          // A save still in flight is newer than this response.
          savingIds.contains(notice.id)
              ? notice.copyWith(isRead: true)
              : notice,
      ]);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }

  /// Marks one notice read at once, then saves it. Returns false only when the
  /// save failed and was rolled back; a repeated tap is ignored.
  Future<bool> markRead(String id) {
    final isUnread = _notices.any((n) => n.id == id && !n.isRead);
    if (!isUnread || savingIds.contains(id)) return Future.value(true);
    return _saveRead({id}, () => _repo.markNoticeRead(id: id));
  }

  /// Same contract as [markRead], for every unread notice.
  Future<bool> markAllRead() {
    final unreadIds = {
      for (final notice in _notices)
        if (!notice.isRead) notice.id,
    };
    if (unreadIds.isEmpty) return Future.value(true);
    return _saveRead(unreadIds, _repo.markAllNoticesRead);
  }

  Future<bool> _saveRead(
    Set<String> ids,
    Future<ApiResponse> Function() save,
  ) async {
    savingIds.addAll(ids);
    _setRead(ids, true);

    final apiResponse = await save();
    if (!ref.mounted) return true;

    final success = apiResponse.response?.statusCode == 200;
    savingIds.removeAll(ids);
    _setRead(ids, success);
    return success;
  }

  void _setRead(Set<String> ids, bool isRead) {
    if (!state.hasValue) return;
    state = AsyncData([
      for (final notice in _notices)
        ids.contains(notice.id) ? notice.copyWith(isRead: isRead) : notice,
    ]);
  }

  // Debug menu.
  void failNextSaveForDebug() =>
      ref.read(mockNoticeApiProvider).failNextSave = true;

  Future<void> failNextLoadForDebug() {
    ref.read(mockNoticeApiProvider).failNextLoad = true;
    return getNotices();
  }

  void clearNotices() => state = const AsyncData([]);
}
