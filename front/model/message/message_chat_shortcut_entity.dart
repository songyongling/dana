// To parse this JSON data, do
//
//     final messageChatShortcutEntity = messageChatShortcutEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'message_chat_shortcut_entity.freezed.dart';
part 'message_chat_shortcut_entity.g.dart';

List<MessageChatShortcutEntity> messageChatShortcutEntityFromJson(String str) => List<MessageChatShortcutEntity>.from(json.decode(str).map((x) => MessageChatShortcutEntity.fromJson(x)));

String messageChatShortcutEntityToJson(List<MessageChatShortcutEntity> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

@freezed
class MessageChatShortcutEntity with _$MessageChatShortcutEntity {
  const factory MessageChatShortcutEntity({
    String? id,
    String? msg,
  }) = _MessageChatShortcutEntity;

  factory MessageChatShortcutEntity.fromJson(Map<String, dynamic> json) => _$MessageChatShortcutEntityFromJson(json);
}
