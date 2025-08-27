// To parse this JSON data, do
//
//     final roomsTagListEntity = roomsTagListEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'rooms_tag_list_entity.freezed.dart';

part 'rooms_tag_list_entity.g.dart';

RoomsTagListEntity roomsTagListEntityFromJson(String str) =>
    RoomsTagListEntity.fromJson(json.decode(str));

String roomsTagListEntityToJson(RoomsTagListEntity data) =>
    json.encode(data.toJson());

@freezed
class RoomsTagListEntity with _$RoomsTagListEntity {
  const factory RoomsTagListEntity({
    List<ListTag>? list,
  }) = _RoomsTagListEntity;

  factory RoomsTagListEntity.fromJson(Map<String, dynamic> json) =>
      _$RoomsTagListEntityFromJson(json);
}

@freezed
class ListTag with _$ListTag {
  const factory ListTag({
    String? id,
    String? name,
    String? pic,
    String? color,
    String? picSmall,
  }) = _ListTag;

  factory ListTag.fromJson(Map<String, dynamic> json) =>
      _$ListTagFromJson(json);
}
