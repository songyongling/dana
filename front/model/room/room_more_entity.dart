// To parse this JSON data, do
//
//     final roomMoreEntity = roomMoreEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_more_entity.freezed.dart';

part 'room_more_entity.g.dart';

RoomMoreEntity roomMoreEntityFromJson(String str) =>
    RoomMoreEntity.fromJson(json.decode(str));

String roomMoreEntityToJson(RoomMoreEntity data) => json.encode(data.toJson());

@freezed
class RoomMoreEntity with _$RoomMoreEntity {
  const factory RoomMoreEntity({
    List<LabelList>? labelList,
    List<FollowRoomList>? followRoomList,
    List<RecRoomList>? recRoomList,
  }) = _RoomMoreEntity;

  factory RoomMoreEntity.fromJson(Map<String, dynamic> json) =>
      _$RoomMoreEntityFromJson(json);
}

@freezed
class FollowRoomList with _$FollowRoomList {
  const factory FollowRoomList({
    String? rid,
    String? uid,
    String? avatar,
  }) = _FollowRoomList;

  factory FollowRoomList.fromJson(Map<String, dynamic> json) =>
      _$FollowRoomListFromJson(json);
}

@freezed
class LabelList with _$LabelList {
  const factory LabelList({
    String? id,
    String? name,
    String? pic,
    String? picSmall,
    String? color,
  }) = _LabelList;

  factory LabelList.fromJson(Map<String, dynamic> json) =>
      _$LabelListFromJson(json);
}

@freezed
class RecRoomList with _$RecRoomList {
  const factory RecRoomList({
    String? rid,
    String? uid,
    String? danaId,
    String? poster,
    String? avatar,
    String? title,
    String? desc,
    String? heatNum,
    String? labelId,
    String? labelName,
    String? labelNameIcon,
    String? labelColor,
    List<dynamic>? voiceList,
    String? beautyUid,
  }) = _RecRoomList;

  factory RecRoomList.fromJson(Map<String, dynamic> json) =>
      _$RecRoomListFromJson(json);
}
