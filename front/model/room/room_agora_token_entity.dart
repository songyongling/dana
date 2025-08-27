// To parse this JSON data, do
//
//     final roomAgoraTokenEntity = roomAgoraTokenEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_agora_token_entity.freezed.dart';
part 'room_agora_token_entity.g.dart';

RoomAgoraTokenEntity roomAgoraTokenEntityFromJson(String str) => RoomAgoraTokenEntity.fromJson(json.decode(str));

String roomAgoraTokenEntityToJson(RoomAgoraTokenEntity data) => json.encode(data.toJson());

@freezed
class RoomAgoraTokenEntity with _$RoomAgoraTokenEntity {
  const factory RoomAgoraTokenEntity({
    String? uid,
    String? channel,
    String? token,
    String? expire,
  }) = _RoomAgoraTokenEntity;

  factory RoomAgoraTokenEntity.fromJson(Map<String, dynamic> json) => _$RoomAgoraTokenEntityFromJson(json);
}
