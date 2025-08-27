// To parse this JSON data, do
//
//     final roomGEntity = roomGEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_g_entity.freezed.dart';
part 'room_g_entity.g.dart';

RoomGEntity roomGEntityFromJson(String str) => RoomGEntity.fromJson(json.decode(str));

String roomGEntityToJson(RoomGEntity data) => json.encode(data.toJson());

@freezed
class RoomGEntity with _$RoomGEntity {
  const factory RoomGEntity({
    List<GameList>? gameList,
  }) = _RoomGEntity;

  factory RoomGEntity.fromJson(Map<String, dynamic> json) => _$RoomGEntityFromJson(json);
}

@freezed
class GameList with _$GameList {
  const factory GameList({
    String? title,
    String? img,
    String? h5,
  }) = _GameList;

  factory GameList.fromJson(Map<String, dynamic> json) => _$GameListFromJson(json);
}
