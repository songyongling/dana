// To parse this JSON data, do
//
//     final worldRankEntity = worldRankEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'world_rank_entity.freezed.dart';
part 'world_rank_entity.g.dart';

WorldRankEntity worldRankEntityFromJson(String str) => WorldRankEntity.fromJson(json.decode(str));

String worldRankEntityToJson(WorldRankEntity data) => json.encode(data.toJson());

@freezed
class WorldRankEntity with _$WorldRankEntity {
  const factory WorldRankEntity({
    List<ListElement>? list,
  }) = _WorldRankEntity;

  factory WorldRankEntity.fromJson(Map<String, dynamic> json) => _$WorldRankEntityFromJson(json);
}

@freezed
class ListElement with _$ListElement {
  const factory ListElement({
    String? rid,
    @JsonKey(name: 'r_nickname') String? rNickname,
    String? uid,
    @JsonKey(name: 'u_nickname') String? uNickname,
    @JsonKey(name: 'u_avatar') String? uAvatar,
    String? tuid,
    @JsonKey(name: 't_nickname') String? tNickname,
    @JsonKey(name: 't_avatar') String? tAvatar,
    @JsonKey(name: 'gift_name') String? giftName,
    @JsonKey(name: 'gift_img') String? giftImg,
    @JsonKey(name: 'gift_num') String? giftNum,
    @JsonKey(name: 'created_at') String? createdAt,
    String? type,
    @JsonKey(name: 'in_room') String? inRoom,
    String? nobleLevelName,
    String? nobleLevel,
    String? nickname,
    String? avatar,
  }) = _ListElement;

  factory ListElement.fromJson(Map<String, dynamic> json) => _$ListElementFromJson(json);
}
