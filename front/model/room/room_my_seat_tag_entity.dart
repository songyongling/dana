// To parse this JSON data, do
//
//     final roomMySeatTagEntity = roomMySeatTagEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_my_seat_tag_entity.freezed.dart';
part 'room_my_seat_tag_entity.g.dart';

RoomMySeatTagEntity roomMySeatTagEntityFromJson(String str) => RoomMySeatTagEntity.fromJson(json.decode(str));

String roomMySeatTagEntityToJson(RoomMySeatTagEntity data) => json.encode(data.toJson());

@freezed
class RoomMySeatTagEntity with _$RoomMySeatTagEntity {
  const factory RoomMySeatTagEntity({
    Con? con,
    List<StyleAry>? styleAry,
  }) = _RoomMySeatTagEntity;

  factory RoomMySeatTagEntity.fromJson(Map<String, dynamic> json) => _$RoomMySeatTagEntityFromJson(json);
}

@freezed
class Con with _$Con {
  const factory Con({
    String? msg,
    @JsonKey(name: 'style_id') String? styleId,
    String? status,
  }) = _Con;

  factory Con.fromJson(Map<String, dynamic> json) => _$ConFromJson(json);
}

@freezed
class StyleAry with _$StyleAry {
  const factory StyleAry({
    String? id,
    String? img,
    String? expire,
  }) = _StyleAry;

  factory StyleAry.fromJson(Map<String, dynamic> json) => _$StyleAryFromJson(json);
}
