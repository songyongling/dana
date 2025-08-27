// To parse this JSON data, do
//
//     final rankListEntity = rankListEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'rank_list_entity.freezed.dart';

part 'rank_list_entity.g.dart';

RankListEntity rankListEntityFromJson(String str) =>
    RankListEntity.fromJson(json.decode(str));

String rankListEntityToJson(RankListEntity data) => json.encode(data.toJson());

@freezed
class RankListEntity with _$RankListEntity {
  const factory RankListEntity({
    ListClass? list,
  }) = _RankListEntity;

  factory RankListEntity.fromJson(Map<String, dynamic> json) =>
      _$RankListEntityFromJson(json);
}

@freezed
class ListClass with _$ListClass {
  const factory ListClass({
    List<Day>? day,
    List<Day>? week,
    List<Day>? month,
  }) = _ListClass;

  factory ListClass.fromJson(Map<String, dynamic> json) =>
      _$ListClassFromJson(json);
}

@freezed
class Day with _$Day {
  const factory Day({
    String? uid,
    String? avatar,
    String? nickname,
    String? sex,
    String? rank,
    String? coinrank,
    String? gap,
    @JsonKey(name: 'noble_level') String? nobleLevel,
  }) = _Day;

  factory Day.fromJson(Map<String, dynamic> json) => _$DayFromJson(json);
}
