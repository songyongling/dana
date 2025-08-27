// To parse this JSON data, do
//
//     final rankRelationListEntity = rankRelationListEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'rank_relation_list_entity.freezed.dart';

part 'rank_relation_list_entity.g.dart';

RankRelationListEntity rankRelationListEntityFromJson(String str) =>
    RankRelationListEntity.fromJson(json.decode(str));

String rankRelationListEntityToJson(RankRelationListEntity data) =>
    json.encode(data.toJson());

@freezed
class RankRelationListEntity with _$RankRelationListEntity {
  const factory RankRelationListEntity({
    ListClass? list,
  }) = _RankRelationListEntity;

  factory RankRelationListEntity.fromJson(Map<String, dynamic> json) =>
      _$RankRelationListEntityFromJson(json);
}

@freezed
class ListClass with _$ListClass {
  const factory ListClass({
    @JsonKey(name: '1') RankRelationLisEntity? xd,
    @JsonKey(name: '2') RankRelationLisEntity? gm,
    @JsonKey(name: '3') RankRelationLisEntity? cp,
    @JsonKey(name: '4') RankRelationLisEntity? sd,
    @JsonKey(name: '5') RankRelationLisEntity? st,
    @JsonKey(name: '6') RankRelationLisEntity? zy,
  }) = _ListClass;

  factory ListClass.fromJson(Map<String, dynamic> json) =>
      _$ListClassFromJson(json);
}

@freezed
class RankRelationLisEntity with _$RankRelationLisEntity {
  const factory RankRelationLisEntity({
    List<RankList>? rankLists,
    UserInfo? userInfo,
  }) = _RankRelationLisEntity;

  factory RankRelationLisEntity.fromJson(Map<String, dynamic> json) =>
      _$RankRelationLisEntityFromJson(json);
}

@freezed
class UserInfo with _$UserInfo {
  const factory UserInfo({
    String? score,
    String? uid,
    String? nickname,
    String? avatar,
    @JsonKey(name: 'opposite_uid') String? oppositeUid,
    @JsonKey(name: 'opposite_nickname') String? oppositeNickname,
    @JsonKey(name: 'opposite_avatar') String? oppositeAvatar,
    String? diff,
    String? rank,
  }) = _UserInfo;

  factory UserInfo.fromJson(Map<String, dynamic> json) =>
      _$UserInfoFromJson(json);
}

@freezed
class RankList with _$RankList {
  const factory RankList({
    String? score,
    String? uid,
    String? nickname,
    String? avatar,
    String? diff,
    String? rank,
    @JsonKey(name: 'opposite_uid') String? oppositeUid,
    @JsonKey(name: 'opposite_nickname') String? oppositeNickname,
    @JsonKey(name: 'opposite_avatar') String? oppositeAvatar,
  }) = _RankList;

  factory RankList.fromJson(Map<String, dynamic> json) =>
      _$RankListFromJson(json);
}
