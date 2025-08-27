// To parse this JSON data, do
//
//     final contractListEntity = contractListEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'contract_list_entity.freezed.dart';

part 'contract_list_entity.g.dart';

ContractListEntity contractListEntityFromJson(String str) =>
    ContractListEntity.fromJson(json.decode(str));

String contractListEntityToJson(ContractListEntity data) =>
    json.encode(data.toJson());

@Freezed(makeCollectionsUnmodifiable: false)
class ContractListEntity with _$ContractListEntity {
  const factory ContractListEntity({
    @JsonKey(name: 'opposite_lists') List<OppositeList>? oppositeLists,
    @JsonKey(name: 'user_info') UserInfo? userInfo,
    @JsonKey(name: 'unbind_coin') String? unbindCoin,
    @JsonKey(name: 'max_seat') String? maxSeat,
    @JsonKey(name: 'bind_num') String? bindNum,
    @JsonKey(name: 'relationship_desc') String? relationshipDesc,
    @JsonKey(name: 'lock_num') String? lockNum,
  }) = _ContractListEntity;

  factory ContractListEntity.fromJson(Map<String, dynamic> json) =>
      _$ContractListEntityFromJson(json);
}

@freezed
class OppositeList with _$OppositeList {
  const factory OppositeList({
    String? uid,
    String? nickname,
    @JsonKey(name: 'head_img') String? headImg,
    String? sex,
    String? desc,
    String? level,
    String? type,
    @JsonKey(name: 'type_format') String? typeFormat,
    String? intimacy,
    @JsonKey(name: 'next_intimacy') String? nextIntimacy,
    @JsonKey(name: 'diff_intimacy') String? diffIntimacy,
  }) = _OppositeList;

  factory OppositeList.fromJson(Map<String, dynamic> json) =>
      _$OppositeListFromJson(json);
}

@freezed
class UserInfo with _$UserInfo {
  const factory UserInfo({
    String? uid,
    String? nickname,
    String? sex,
    String? desc,
    @JsonKey(name: 'head_img') String? headImg,
    @JsonKey(name: 'show_relationship_card') String? showRCard,
    @JsonKey(name: 'hidden_relationship') String? hiddenRelation,
  }) = _UserInfo;

  factory UserInfo.fromJson(Map<String, dynamic> json) =>
      _$UserInfoFromJson(json);
}
