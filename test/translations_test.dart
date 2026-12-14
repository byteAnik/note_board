import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  Set<String> keysOf(Map<String, dynamic> json, [String prefix = '']) => {
    for (final MapEntry(:key, :value) in json.entries)
      if (value is Map<String, dynamic>)
        ...keysOf(value, '$prefix$key.')
      else
        '$prefix$key',
  };

  Set<String> load(String language) => keysOf(
    jsonDecode(File('assets/translations/$language.json').readAsStringSync()),
  );

  test('English and Bangla have the same keys', () {
    expect(load('bn'), load('en'));
  });
}
