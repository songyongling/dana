// To parse this JSON data, do
//
//     final roomRankHourEntity = roomRankHourEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_rank_hour_entity.freezed.dart';
part 'room_rank_hour_entity.g.dart';

RoomRankHourEntity roomRankHourEntityFromJson(String str) => RoomRankHourEntity.fromJson(json.decode(str));

String roomRankHourEntityToJson(RoomRankHourEntity data) => json.encode(data.toJson());

@freezed
class RoomRankHourEntity with _$RoomRankHourEntity {
  const factory RoomRankHourEntity({
    List<PrevHourTopRoom>? rankLists,
    List<PrevHourTopRoom>? prevHourTopRoom,
    PrevHourTopRoom? userInfo,
  }) = _RoomRankHourEntity;

  factory RoomRankHourEntity.fromJson(Map<String, dynamic> json) => _$RoomRankHourEntityFromJson(json);
}

@freezed
class PrevHourTopRoom with _$PrevHourTopRoom {
  const factory PrevHourTopRoom({
    String? uid,
    String? score,
    String? nickname,
    String? avatar,
    String? diff,
    String? rank,
    List<PrevHourTopRoomUserList>? userLists,
  }) = _PrevHourTopRoom;

  factory PrevHourTopRoom.fromJson(Map<String, dynamic> json) => _$PrevHourTopRoomFromJson(json);
}

@freezed
class PrevHourTopRoomUserList with _$PrevHourTopRoomUserList {
  const factory PrevHourTopRoomUserList({
    String? uid,
    String? score,
    String? nickname,
    String? avatar,
    String? diff,
    String? rank,
  }) = _PrevHourTopRoomUserList;

  factory PrevHourTopRoomUserList.fromJson(Map<String, dynamic> json) => _$PrevHourTopRoomUserListFromJson(json);
}

@freezed
class UserInfo with _$UserInfo {
  const factory UserInfo({
    String? uid,
    String? score,
    String? nickname,
    String? avatar,
    String? diff,
    String? rank,
    List<UserInfoUserList>? userLists,
  }) = _UserInfo;

  factory UserInfo.fromJson(Map<String, dynamic> json) => _$UserInfoFromJson(json);
}

@freezed
class UserInfoUserList with _$UserInfoUserList {
  const factory UserInfoUserList({
    String? uid,
    String? score,
    String? nickname,
    String? avatar,
    String? diff,
    String? rank,
  }) = _UserInfoUserList;

  factory UserInfoUserList.fromJson(Map<String, dynamic> json) => _$UserInfoUserListFromJson(json);
}
