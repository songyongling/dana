// To parse this JSON data, do
//
//     final tabRoomListEntity = tabRoomListEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'tab_room_list_entity.freezed.dart';

part 'tab_room_list_entity.g.dart';

TabRoomListEntity tabRoomListEntityFromJson(String str) =>
    TabRoomListEntity.fromJson(json.decode(str));

String tabRoomListEntityToJson(TabRoomListEntity data) =>
    json.encode(data.toJson());

@freezed
class TabRoomListEntity with _$TabRoomListEntity {
  const factory TabRoomListEntity({
    List<RoomList>? roomList,
    String? total,
    String? totalPage,
  }) = _TabRoomListEntity;

  factory TabRoomListEntity.fromJson(Map<String, dynamic> json) =>
      _$TabRoomListEntityFromJson(json);
}

@freezed
class RoomList with _$RoomList {
  const factory RoomList({
    String? rid,
    String? danaId,
    String? uid,
    String? avatar,
    String? title,
    String? desc,
    String? heatNum,
    String? labelId,
    String? labelName,
    String? poster,
    String? country,
    String? labelColor,
    @JsonKey(name: 'red_envelope') String? redEnvelope,
    String? labelNameIcon,
    List<VoiceList>? voiceList,
    @JsonKey(name: 'beauty_uid') String? beautyUid,
    String? boxUrl,
    int? boxLv,
    double? boxExpPercent,
  }) = _RoomList;

  factory RoomList.fromJson(Map<String, dynamic> json) =>
      _$RoomListFromJson(json);
}

@freezed
class VoiceList with _$VoiceList {
  const factory VoiceList({
    String? uid,
    String? avatar,
  }) = _VoiceList;

  factory VoiceList.fromJson(Map<String, dynamic> json) =>
      _$VoiceListFromJson(json);
}
