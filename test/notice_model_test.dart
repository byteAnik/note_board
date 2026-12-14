import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:notic_board_app/features/note_book/domain/model/notice_model.dart';

void main() {
  test('every mock notice survives fromJson and toJson unchanged', () {
    final json = jsonDecode(
      File('assets/mock/notices.json').readAsStringSync(),
    );
    for (final notice in json['notices'] as List) {
      expect(NoticeModel.fromJson(notice).toJson(), notice);
    }
  });
}
