// To parse this JSON data, do
//
//     final mineNobleDetailEntity = mineNobleDetailEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'mine_noble_detail_entity.freezed.dart';

part 'mine_noble_detail_entity.g.dart';

MineNobleDetailEntity mineNobleDetailEntityFromJson(String str) =>
    MineNobleDetailEntity.fromJson(json.decode(str));

String mineNobleDetailEntityToJson(MineNobleDetailEntity data) =>
    json.encode(data.toJson());

@freezed
class MineNobleDetailEntity with _$MineNobleDetailEntity {
  const factory MineNobleDetailEntity({
    @JsonKey(name: 'noble_value') String? nobleValue,
    @JsonKey(name: 'start_time') String? startTime,
    @JsonKey(name: 'end_time') String? endTime,
    @JsonKey(name: 'nobel_level') String? nobelLevel,
    @JsonKey(name: 'diff_day') String? leftDays,
    @JsonKey(name: 'nobel_level_mapping') List<String>? nobleLevelMapping,
    @JsonKey(name: 'noble_value_config') List<String>? nobleValueConfig,
  }) = _MineNobleDetailEntity;

  factory MineNobleDetailEntity.fromJson(Map<String, dynamic> json) =>
      _$MineNobleDetailEntityFromJson(json);
}
