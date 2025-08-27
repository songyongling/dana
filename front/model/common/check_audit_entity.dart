// To parse this JSON data, do
//
//     final checkAuditEntity = checkAuditEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'check_audit_entity.freezed.dart';

part 'check_audit_entity.g.dart';

CheckAuditEntity checkAuditEntityFromJson(String str) =>
    CheckAuditEntity.fromJson(json.decode(str));

String checkAuditEntityToJson(CheckAuditEntity data) =>
    json.encode(data.toJson());

@freezed
class CheckAuditEntity with _$CheckAuditEntity {
  const factory CheckAuditEntity({
    Dev? dev,
    Dev? online,
    String? status,
  }) = _CheckAuditEntity;

  factory CheckAuditEntity.fromJson(Map<String, dynamic> json) =>
      _$CheckAuditEntityFromJson(json);
}

@freezed
class Dev with _$Dev {
  const factory Dev({
    String? main,
    String? passport,
    String? pic,
    String? h5,
  }) = _Dev;

  factory Dev.fromJson(Map<String, dynamic> json) => _$DevFromJson(json);
}
