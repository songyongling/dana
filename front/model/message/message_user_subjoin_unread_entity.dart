// To parse this JSON data, do
//
//     final messageUserSubjoinUnreadEntity = messageUserSubjoinUnreadEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'message_user_subjoin_unread_entity.freezed.dart';
part 'message_user_subjoin_unread_entity.g.dart';

MessageUserSubjoinUnreadEntity messageUserSubjoinUnreadEntityFromJson(String str) => MessageUserSubjoinUnreadEntity.fromJson(json.decode(str));

String messageUserSubjoinUnreadEntityToJson(MessageUserSubjoinUnreadEntity data) => json.encode(data.toJson());

@freezed
class MessageUserSubjoinUnreadEntity with _$MessageUserSubjoinUnreadEntity {
  const factory MessageUserSubjoinUnreadEntity({
    String? uid,
    String? unreadCount,
  }) = _MessageUserSubjoinUnreadEntity;

  factory MessageUserSubjoinUnreadEntity.fromJson(Map<String, dynamic> json) => _$MessageUserSubjoinUnreadEntityFromJson(json);
}