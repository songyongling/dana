// To parse this JSON data, do
//
//     final roomNewPlayerPublicChatEntity = roomNewPlayerPublicChatEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_new_player_public_chat_entity.freezed.dart';

part 'room_new_player_public_chat_entity.g.dart';

RoomNewPlayerPublicChatEntity roomNewPlayerPublicChatEntityFromJson(
        String str) =>
    RoomNewPlayerPublicChatEntity.fromJson(json.decode(str));

String roomNewPlayerPublicChatEntityToJson(
        RoomNewPlayerPublicChatEntity data) =>
    json.encode(data.toJson());

@freezed
class RoomNewPlayerPublicChatEntity with _$RoomNewPlayerPublicChatEntity {
  const factory RoomNewPlayerPublicChatEntity({
    UserInfo? userInfo,
    String? type,
  }) = _RoomNewPlayerPublicChatEntity;

  factory RoomNewPlayerPublicChatEntity.fromJson(Map<String, dynamic> json) =>
      _$RoomNewPlayerPublicChatEntityFromJson(json);
}

@freezed
class UserInfo with _$UserInfo {
  const factory UserInfo({
    @JsonKey(name: 'head_img') String? headImg,
    String? nickname,
    String? uid,
  }) = _UserInfo;

  factory UserInfo.fromJson(Map<String, dynamic> json) =>
      _$UserInfoFromJson(json);
}
