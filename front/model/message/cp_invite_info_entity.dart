// To parse this JSON data, do
//
//     final cpInviteInfoEntity = cpInviteInfoEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'cp_invite_info_entity.freezed.dart';
part 'cp_invite_info_entity.g.dart';

CpInviteInfoEntity cpInviteInfoEntityFromJson(String str) => CpInviteInfoEntity.fromJson(json.decode(str));

String cpInviteInfoEntityToJson(CpInviteInfoEntity data) => json.encode(data.toJson());

@freezed
class CpInviteInfoEntity with _$CpInviteInfoEntity {
  const factory CpInviteInfoEntity({
    String? id,
    @JsonKey(name: 'user_info') Info? userInfo,
    @JsonKey(name: 'opposite_info') Info? oppositeInfo,
    String? type,
    @JsonKey(name: 'type_format') String? typeFormat,
  }) = _CpInviteInfoEntity;

  factory CpInviteInfoEntity.fromJson(Map<String, dynamic> json) => _$CpInviteInfoEntityFromJson(json);
}

@freezed
class Info with _$Info {
  const factory Info({
    String? uid,
    String? nickname,
    @JsonKey(name: 'head_img') String? headImg,
    String? sex,
    String? desc,
  }) = _Info;

  factory Info.fromJson(Map<String, dynamic> json) => _$InfoFromJson(json);
}
