// To parse this JSON data, do
//
//     final roomPersonalDataEntity = roomPersonalDataEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_personal_data_entity.freezed.dart';

part 'room_personal_data_entity.g.dart';

RoomPersonalDataEntity roomPersonalDataEntityFromJson(String str) =>
    RoomPersonalDataEntity.fromJson(json.decode(str));

String roomPersonalDataEntityToJson(RoomPersonalDataEntity data) =>
    json.encode(data.toJson());

@freezed
class RoomPersonalDataEntity with _$RoomPersonalDataEntity {
  const factory RoomPersonalDataEntity({
    String? uid,
    String? nickname,
    @JsonKey(name: 'head_img') String? headImg,
    String? sex,
    String? rid,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
    String? desc,
    String? coinrank,
    @JsonKey(name: 'rank_level') String? rankLevel,
    String? age,
    String? userType,
    GiftWall? giftWall,
    String? isBlack,
    String? isConcern,
    String? avatarFrame,
    String? titleFrame,
    @JsonKey(name: 'beauty_account_info') BeautyAccountInfo? beautyAccountInfo,
    @JsonKey(name: 'noble_level') String? nobleLevel,
    @JsonKey(name: 'relationship_info') RelationInfo? relationInfo,
    @JsonKey(name: 'show_relationship_card') String? showRCard,
    @JsonKey(name: 'hidden_relationship') String? hiddenRelation,
    @JsonKey(name: 'is_official_account') String? isOfficial,
    @JsonKey(name: 'affiliated_guild_name') String? unionName,
    @JsonKey(name: 'gift_hail_total_num') String? giftExhibitionTotalNum,
    @JsonKey(name: 'gift_hail_complete_num') String? giftExhibitionLightNum,
  }) = _RoomPersonalDataEntity;

  factory RoomPersonalDataEntity.fromJson(Map<String, dynamic> json) =>
      _$RoomPersonalDataEntityFromJson(json);
}

@freezed
class BeautyAccountInfo with _$BeautyAccountInfo {
  const factory BeautyAccountInfo({
    String? id,
    @JsonKey(name: 'beauty_uid') String? beautyUid,
    String? uid,
    String? status,
    @JsonKey(name: 'effective_time') String? effectiveTime,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
    @JsonKey(name: 'wear_status') String? wearStatus,
  }) = _BeautyAccountInfo;

  factory BeautyAccountInfo.fromJson(Map<String, dynamic> json) =>
      _$BeautyAccountInfoFromJson(json);
}

@freezed
class GiftWall with _$GiftWall {
  const factory GiftWall({
    List<ListElement>? list,
    String? total,
    String? light,
  }) = _GiftWall;

  factory GiftWall.fromJson(Map<String, dynamic> json) =>
      _$GiftWallFromJson(json);
}

@freezed
class ListElement with _$ListElement {
  const factory ListElement({
    @JsonKey(name: 'gift_id') String? giftId,
    String? title,
    String? price,
    String? spic,
    String? light,
    String? num,
  }) = _ListElement;

  factory ListElement.fromJson(Map<String, dynamic> json) =>
      _$ListElementFromJson(json);
}

@freezed
class RelationInfo with _$RelationInfo {
  const factory RelationInfo({
    String? uid,
    String? nickname,
    @JsonKey(name: 'head_img') String? headImg,
    String? sex,
    String? desc,
    String? intimacy,
    String? level,
    String? type,
    @JsonKey(name: 'type_format') String? typeFormat,
    @JsonKey(name: 'next_intimacy') String? nextIntimacy,
    @JsonKey(name: 'diff_intimacy') String? diffIntimacy,
  }) = _RelationInfo;

  factory RelationInfo.fromJson(Map<String, dynamic> json) =>
      _$RelationInfoFromJson(json);
}
