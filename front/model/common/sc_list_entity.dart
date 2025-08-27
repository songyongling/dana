// To parse this JSON data, do
//
//     final scListEntity = scListEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'sc_list_entity.freezed.dart';

part 'sc_list_entity.g.dart';

ScListEntity scListEntityFromJson(String str) =>
    ScListEntity.fromJson(json.decode(str));

String scListEntityToJson(ScListEntity data) => json.encode(data.toJson());

@freezed
class ScListEntity with _$ScListEntity {
  const factory ScListEntity({
    String? status,
    List<Config>? config,
    String? rule,
    String? money,
  }) = _ScListEntity;

  factory ScListEntity.fromJson(Map<String, dynamic> json) =>
      _$ScListEntityFromJson(json);
}

Config configEntityFromJson(String str) => Config.fromJson(json.decode(str));

@freezed
class Config with _$Config {
  const factory Config({
    String? money,
    List<Award>? award,
  }) = _Config;

  factory Config.fromJson(Map<String, dynamic> json) => _$ConfigFromJson(json);
}

@freezed
class Award with _$Award {
  const factory Award({
    String? id,
    String? func,
    String? expire,
    String? name,
    String? pic,
  }) = _Award;

  factory Award.fromJson(Map<String, dynamic> json) => _$AwardFromJson(json);
}
