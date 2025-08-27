// To parse this JSON data, do
//
//     final roomTopNotiEntity = roomTopNotiEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_top_noti_entity.freezed.dart';
part 'room_top_noti_entity.g.dart';

RoomTopNotiEntity roomTopNotiEntityFromJson(String str) => RoomTopNotiEntity.fromJson(json.decode(str));

String roomTopNotiEntityToJson(RoomTopNotiEntity data) => json.encode(data.toJson());

@freezed
class RoomTopNotiEntity with _$RoomTopNotiEntity {
  const factory RoomTopNotiEntity({
    String? msg,
    String? propId,
    Preform? preform,
  }) = _RoomTopNotiEntity;

  factory RoomTopNotiEntity.fromJson(Map<String, dynamic> json) => _$RoomTopNotiEntityFromJson(json);
}

@freezed
class Preform with _$Preform {
  const factory Preform({
    String? baseMap,
    String? wide,
    String? height,
  }) = _Preform;

  factory Preform.fromJson(Map<String, dynamic> json) => _$PreformFromJson(json);
}
