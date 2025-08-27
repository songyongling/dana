// To parse this JSON data, do
//
//     final roomMuteEntity = roomMuteEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_mute_entity.freezed.dart';
part 'room_mute_entity.g.dart';

RoomMuteEntity roomMuteEntityFromJson(String str) => RoomMuteEntity.fromJson(json.decode(str));

String roomMuteEntityToJson(RoomMuteEntity data) => json.encode(data.toJson());

@Freezed(makeCollectionsUnmodifiable: false)
class RoomMuteEntity with _$RoomMuteEntity {
  const factory RoomMuteEntity({
    List<ListElement>? list,
  }) = _RoomMuteEntity;

  factory RoomMuteEntity.fromJson(Map<String, dynamic> json) => _$RoomMuteEntityFromJson(json);
}

@freezed
class ListElement with _$ListElement {
  const factory ListElement({
    String? uid,
    String? nickname,
    String? avatar,
    String? sex,
  }) = _ListElement;

  factory ListElement.fromJson(Map<String, dynamic> json) => _$ListElementFromJson(json);
}
