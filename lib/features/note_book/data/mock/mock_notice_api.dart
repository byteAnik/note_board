import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Fake notice server. Dio hands every request to this adapter instead of the
/// network, and it answers from `assets/mock/notices.json`.
///
/// Read flags live in memory, so the next GET returns the new state, and are
/// also saved in local storage, so they survive an app restart.
class MockNoticeApi implements HttpClientAdapter {
  MockNoticeApi({
    required this.sharedPreferences,
    this.loadDelay = const Duration(seconds: 5),
    this.saveDelay = const Duration(milliseconds: 500),
    this.isOnline = hasInternet,
  });

  static const _assetPath = 'assets/mock/notices.json';
  static const _readIdsKey = 'read_notice_ids';

  final SharedPreferences sharedPreferences;
  final Duration loadDelay;
  final Duration saveDelay;
  final Future<bool> Function() isOnline;

  /// Debug switches: each makes the next matching call fail once.
  bool failNextLoad = false;
  bool failNextSave = false;

  List<Map<String, dynamic>>? _notices;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isLoad = options.method == 'GET';
    await Future<void>.delayed(isLoad ? loadDelay : saveDelay);

    if (!await isOnline()) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'No internet connection',
      );
    }
    if (_takeFailure(isLoad: isLoad)) {
      return _json(500, {'message': 'Mock server error'});
    }

    final notices = await _loadNotices();
    final path = options.uri.pathSegments;

    if (isLoad && listEquals(path, ['notices'])) {
      final unreadOnly = options.uri.queryParameters['filter'] == 'unread';
      return _json(200, {
        'server_time': DateTime.now().toUtc().toIso8601String(),
        'notices': [
          for (final notice in notices)
            if (!unreadOnly || notice['is_read'] == false) notice,
        ],
      });
    }

    if (options.method == 'POST' && listEquals(path, ['notices', 'read-all'])) {
      final unread = notices.where((n) => n['is_read'] == false).toList();
      for (final notice in unread) {
        notice['is_read'] = true;
      }
      await _saveReadIds(notices);
      return _json(200, {'updated': unread.length});
    }

    if (options.method == 'POST' &&
        path.length == 3 &&
        path.first == 'notices' &&
        path.last == 'read') {
      for (final notice in notices) {
        if (notice['id'] != path[1]) continue;
        notice['is_read'] = true;
        await _saveReadIds(notices);
        return _json(200, {'id': path[1], 'is_read': true});
      }
    }

    return _json(404, {'message': 'Not found'});
  }

  bool _takeFailure({required bool isLoad}) {
    final fail = isLoad ? failNextLoad : failNextSave;
    if (isLoad) {
      failNextLoad = false;
    } else {
      failNextSave = false;
    }
    return fail;
  }

  Future<List<Map<String, dynamic>>> _loadNotices() async {
    final cached = _notices;
    if (cached != null) return cached;

    final json = jsonDecode(await rootBundle.loadString(_assetPath));
    final notices = List<Map<String, dynamic>>.from(json['notices'] as List);
    final readIds = sharedPreferences.getStringList(_readIdsKey) ?? const [];
    for (final notice in notices) {
      if (readIds.contains(notice['id'])) notice['is_read'] = true;
    }
    return _notices ??= notices;
  }

  Future<void> _saveReadIds(List<Map<String, dynamic>> notices) =>
      sharedPreferences.setStringList(_readIdsKey, [
        for (final notice in notices)
          if (notice['is_read'] == true) notice['id'] as String,
      ]);

  ResponseBody _json(int statusCode, Map<String, dynamic> body) =>
      ResponseBody.fromString(
        jsonEncode(body),
        statusCode,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );

  @override
  void close({bool force = false}) {}
}

/// The mock never touches the network, so it looks up a host name to find out
/// whether the device is online. Turning the internet off then shows the real
/// error state.
Future<bool> hasInternet() async {
  // No DNS lookup on web; the macOS sandbox blocks it by default.
  if (kIsWeb || Platform.isMacOS) return true;
  try {
    final result = await InternetAddress.lookup(
      'example.com',
    ).timeout(const Duration(seconds: 3));
    return result.isNotEmpty;
  } catch (_) {
    return false;
  }
}
