// To parse this JSON data, do
//
//     final giftWallListEntity = giftWallListEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'gift_wall_list_entity.freezed.dart';

part 'gift_wall_list_entity.g.dart';

GiftWallListEntity giftWallListEntityFromJson(String str) =>
    GiftWallListEntity.fromJson(json.decode(str));

String giftWallListEntityToJson(GiftWallListEntity data) =>
    json.encode(data.toJson());

@freezed
class GiftWallListEntity with _$GiftWallListEntity {
  const factory GiftWallListEntity({
    @JsonKey(name: 'light_list') List<LightListElement>? lightList,
    @JsonKey(name: 'not_illuminated_list')
    List<LightListElement>? notIlluminatedList,
    @JsonKey(name: 'light_list_count') String? lightListCount,
    @JsonKey(name: 'not_illuminated_list_count') String? notLightListCount,
  }) = _GiftWallListEntity;

  factory GiftWallListEntity.fromJson(Map<String, dynamic> json) =>
      _$GiftWallListEntityFromJson(json);
}

@freezed
class LightListElement with _$LightListElement {
  const factory LightListElement({
    @JsonKey(name: 'gift_id') String? giftId,
    String? title,
    String? price,
    String? spic,
    String? num,
  }) = _LightListElement;

  factory LightListElement.fromJson(Map<String, dynamic> json) =>
      _$LightListElementFromJson(json);
}
