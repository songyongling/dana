// To parse this JSON data, do
//
//     final onlineListRankUserEntity = onlineListRankUserEntityFromJson(jsonString);

import 'package:encounter/model/mine/medal_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'online_list_rank_user_entity.freezed.dart';

part 'online_list_rank_user_entity.g.dart';

OnlineListRankUserEntity onlineListRankUserEntityFromJson(String str) =>
    OnlineListRankUserEntity.fromJson(json.decode(str));

String onlineListRankUserEntityToJson(OnlineListRankUserEntity data) =>
    json.encode(data.toJson());

@freezed
class OnlineListRankUserEntity with _$OnlineListRankUserEntity {
  const factory OnlineListRankUserEntity({
    List<ListElement>? list,
    UserRank? userRank,
  }) = _OnlineListRankUserEntity;

  factory OnlineListRankUserEntity.fromJson(Map<String, dynamic> json) =>
      _$OnlineListRankUserEntityFromJson(json);
}

@freezed
class ListElement with _$ListElement {
  const factory ListElement({
    String? rid,
    String? uid,
    String? nickname,
    String? avatar,
    Object? sex,
    String? coinrank,
    int? score,
    String? rank,
    int? nobleLevel,
    int? wealthLevel,
    int? charmLevel,
    String? country,
    String? countryCode,
    String? role,
    String? danaId,
    List<MedalModel>? medals,
  }) = _ListElement;

  factory ListElement.fromJson(Map<String, dynamic> json) =>
      _$ListElementFromJson(json);
}

@freezed
class UserRank with _$UserRank {
  const factory UserRank({
    String? rid,
    String? uid,
    String? nickname,
    String? avatar,
    Object? sex,
    String? coinrank,
    int? score,
    String? rank,
    String? diff,
    int? nobleLevel,
  }) = _UserRank;

  factory UserRank.fromJson(Map<String, dynamic> json) =>
      _$UserRankFromJson(json);
}
