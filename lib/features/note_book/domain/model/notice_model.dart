import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice_model.freezed.dart';

/// Body of `GET /notices`.
@freezed
class NoticeListModel with _$NoticeListModel {
  const NoticeListModel({required this.serverTime, required this.notices});

  @override
  final DateTime serverTime;
  @override
  final List<NoticeModel> notices;

  factory NoticeListModel.fromJson(Map<String, dynamic> json) {
    return NoticeListModel(
      serverTime: DateTime.parse(json['server_time'] as String),
      notices: (json['notices'] as List)
          .map((e) => NoticeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'server_time': serverTime.toIso8601String(),
      'notices': notices.map((e) => e.toJson()).toList(),
    };
  }
}

/// freezed only adds `copyWith`, `==` and `toString`; the JSON mapping is here.
@freezed
class NoticeModel with _$NoticeModel {
  const NoticeModel({
    required this.id,
    required this.category,
    required this.titleEn,
    required this.titleBn,
    required this.bodyEn,
    required this.bodyBn,
    required this.publishedAt,
    required this.isRead,
  });

  @override
  final String id;
  @override
  final String category;
  @override
  final String titleEn;
  @override
  final String titleBn;
  @override
  final String bodyEn;
  @override
  final String bodyBn;

  /// Time of day only (`HH:mm:ss`): the API sends no date.
  @override
  final String publishedAt;
  @override
  final bool isRead;

  factory NoticeModel.fromJson(Map<String, dynamic> json) {
    return NoticeModel(
      id: json['id'] as String,
      category: json['category'] as String,
      titleEn: json['title_en'] as String,
      titleBn: json['title_bn'] as String,
      bodyEn: json['body_en'] as String,
      bodyBn: json['body_bn'] as String,
      publishedAt: json['published_at'] as String,
      isRead: json['is_read'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'title_en': titleEn,
      'title_bn': titleBn,
      'body_en': bodyEn,
      'body_bn': bodyBn,
      'published_at': publishedAt,
      'is_read': isRead,
    };
  }

  String title(String languageCode) => languageCode == 'bn' ? titleBn : titleEn;

  String body(String languageCode) => languageCode == 'bn' ? bodyBn : bodyEn;
}
