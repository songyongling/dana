// To parse this JSON data, do
//
//     final cpInviteMessageEntity = cpInviteMessageEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'cp_invite_message_entity.freezed.dart';

part 'cp_invite_message_entity.g.dart';

CpInviteMessageEntity cpInviteMessageEntityFromJson(String str) =>
    CpInviteMessageEntity.fromJson(json.decode(str));

String cpInviteMessageEntityToJson(CpInviteMessageEntity data) =>
    json.encode(data.toJson());

@freezed
class CpInviteMessageEntity with _$CpInviteMessageEntity {
  const factory CpInviteMessageEntity({
    String? id,
    String? desc,
    String? type,
    @JsonKey(name: 'type_format') String? typeFormat,
  }) = _CpInviteMessageEntity;

  factory CpInviteMessageEntity.fromJson(Map<String, dynamic> json) =>
      _$CpInviteMessageEntityFromJson(json);
}
