import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'rank_top3_entity.freezed.dart';

part 'rank_top3_entity.g.dart';

List<UserInfoOfRank> listUserInfoOfRankFromJson(List<dynamic> listStr) =>
    List.from(listStr ?? []).map((e) {
      return UserInfoOfRank.fromJson(e is Map<String,dynamic> ? e: json.decode(e));
    }).toList();

@freezed
class UserInfoOfRank with _$UserInfoOfRank {
  const factory UserInfoOfRank({
    required String? userId,
    required String? danaId,
    required String? nickName,
    required String? avatar,
    required int? sex,
    required String? country,
    required int? rankVal,
    required int? rankIndex,
    required int? wealthLv,
    required int? charmLv,
    required int? nobleLevel,
  }) = _UserInfoOfRank;

  factory UserInfoOfRank.fromJson(Map<String, dynamic> json) =>
      _$UserInfoOfRankFromJson(json);
}
