// To parse this JSON data, do
//
//     final roomSettingBackgroundEntity = roomSettingBackgroundEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_setting_background_entity.freezed.dart';
part 'room_setting_background_entity.g.dart';

RoomSettingBackgroundEntity roomSettingBackgroundEntityFromJson(String str) => RoomSettingBackgroundEntity.fromJson(json.decode(str));

String roomSettingBackgroundEntityToJson(RoomSettingBackgroundEntity data) => json.encode(data.toJson());

@freezed
class RoomSettingBackgroundEntity with _$RoomSettingBackgroundEntity {
  const factory RoomSettingBackgroundEntity({
    List<ListElement>? list,
  }) = _RoomSettingBackgroundEntity;

  factory RoomSettingBackgroundEntity.fromJson(Map<String, dynamic> json) => _$RoomSettingBackgroundEntityFromJson(json);
}

@freezed
class ListElement with _$ListElement {
  const factory ListElement({
    String? background,
    String? use,
  }) = _ListElement;

  factory ListElement.fromJson(Map<String, dynamic> json) => _$ListElementFromJson(json);
}
