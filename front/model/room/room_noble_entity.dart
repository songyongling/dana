// To parse this JSON data, do
//
//     final roomNobleEntity = roomNobleEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_noble_entity.freezed.dart';
part 'room_noble_entity.g.dart';

RoomNobleEntity roomNobleEntityFromJson(String str) => RoomNobleEntity.fromJson(json.decode(str));

String roomNobleEntityToJson(RoomNobleEntity data) => json.encode(data.toJson());

@freezed
class RoomNobleEntity with _$RoomNobleEntity {
  const factory RoomNobleEntity({
    List<UserRank>? list,
    UserRank? userRank,
  }) = _RoomNobleEntity;

  factory RoomNobleEntity.fromJson(Map<String, dynamic> json) => _$RoomNobleEntityFromJson(json);
}

@freezed
class UserRank with _$UserRank {
  const factory UserRank({
    String? uid,
    String? score,
    String? nickname,
    String? avatar,
    String? diff,
    @JsonKey(name: 'diff_next') String? diffNext,
    @JsonKey(name: 'diff_next_level') String? diffNextLevel,
    String? coinrank,
    String? rank,
    @JsonKey(name: 'noble_level') String? nobleLevel,
    String? sex,
  }) = _UserRank;

  factory UserRank.fromJson(Map<String, dynamic> json) => _$UserRankFromJson(json);
}
