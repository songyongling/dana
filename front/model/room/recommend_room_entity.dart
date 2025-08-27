// To parse this JSON data, do
//
//     final recommendRoomEntity = recommendRoomEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'recommend_room_entity.freezed.dart';
part 'recommend_room_entity.g.dart';

RecommendRoomEntity recommendRoomEntityFromJson(String str) => RecommendRoomEntity.fromJson(json.decode(str));

String recommendRoomEntityToJson(RecommendRoomEntity data) => json.encode(data.toJson());

@freezed
class RecommendRoomEntity with _$RecommendRoomEntity {
  const factory RecommendRoomEntity({
    List<RoomList>? roomList,
  }) = _RecommendRoomEntity;
  factory RecommendRoomEntity.fromJson(Map<String, dynamic> json) => _$RecommendRoomEntityFromJson(json);
}

@freezed
class RoomList with _$RoomList {
  const factory RoomList({
    String? rid,
    String? uid,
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
    String? topTm,
  }) = _RoomList;

  factory RoomList.fromJson(Map<String, dynamic> json) => _$RoomListFromJson(json);
}
