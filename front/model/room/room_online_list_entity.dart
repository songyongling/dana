// To parse this JSON data, do
//
//     final roomOnlineListEntity = roomOnlineListEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

import 'online_list_rank_user_entity.dart';

part 'room_online_list_entity.freezed.dart';

part 'room_online_list_entity.g.dart';

RoomOnlineListEntity roomOnlineListEntityFromJson(String str) =>
    RoomOnlineListEntity.fromJson(json.decode(str));

String roomOnlineListEntityToJson(RoomOnlineListEntity data) =>
    json.encode(data.toJson());

@freezed
class RoomOnlineListEntity with _$RoomOnlineListEntity {
  const factory RoomOnlineListEntity({
    List<ListElement>? list,
    String? score,
    int? num,
  }) = _RoomOnlineListEntity;

  factory RoomOnlineListEntity.fromJson(Map<String, dynamic> json) =>
      _$RoomOnlineListEntityFromJson(json);
}
