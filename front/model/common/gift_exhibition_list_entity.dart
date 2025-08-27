// To parse this JSON data, do
//
//     final giftExhibitionListEntity = giftExhibitionListEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'gift_exhibition_list_entity.freezed.dart';

part 'gift_exhibition_list_entity.g.dart';

GiftExhibitionListEntity giftExhibitionListEntityFromJson(String str) =>
    GiftExhibitionListEntity.fromJson(json.decode(str));

String giftExhibitionListEntityToJson(GiftExhibitionListEntity data) =>
    json.encode(data.toJson());

@freezed
class GiftExhibitionListEntity with _$GiftExhibitionListEntity {
  const factory GiftExhibitionListEntity({
    ListClass? list,
    String? completeNum,
    String? totalNum,
    String? isOthers,
    String? explain,
    String? script,
    String? isReceive,
  }) = _GiftExhibitionListEntity;

  factory GiftExhibitionListEntity.fromJson(Map<String, dynamic> json) =>
      _$GiftExhibitionListEntityFromJson(json);
}

@freezed
class ListClass with _$ListClass {
  const factory ListClass({
    List<Nomal>? special,
    List<Nomal>? nomal,
  }) = _ListClass;

  factory ListClass.fromJson(Map<String, dynamic> json) =>
      _$ListClassFromJson(json);
}

@freezed
class Nomal with _$Nomal {
  const factory Nomal({
    String? propId,
    String? propNum,
    String? achieveNum,
    String? propName,
    String? propPic,
    String? propPrice,
    String? status,
  }) = _Nomal;

  factory Nomal.fromJson(Map<String, dynamic> json) => _$NomalFromJson(json);
}
