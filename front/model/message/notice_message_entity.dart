// To parse this JSON data, do
//
//     final noticeMessageEntity = noticeMessageEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'notice_message_entity.freezed.dart';

part 'notice_message_entity.g.dart';

NoticeMessageEntity noticeMessageEntityFromJson(String str) =>
    NoticeMessageEntity.fromJson(json.decode(str));

String noticeMessageEntityToJson(NoticeMessageEntity data) =>
    json.encode(data.toJson());

@freezed
class NoticeMessageEntity with _$NoticeMessageEntity {
  const factory NoticeMessageEntity({
    String? desc,
    String? url,
    @JsonKey(name: 'underline_msg') String? underlineMsg,
  }) = _NoticeMessageEntity;

  factory NoticeMessageEntity.fromJson(Map<String, dynamic> json) =>
      _$NoticeMessageEntityFromJson(json);
}
