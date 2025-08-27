// To parse this JSON data, do
//
//     final repostListEntity = repostListEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'repost_list_entity.freezed.dart';

part 'repost_list_entity.g.dart';

RepostListEntity repostListEntityFromJson(String str) =>
    RepostListEntity.fromJson(json.decode(str));

String repostListEntityToJson(RepostListEntity data) =>
    json.encode(data.toJson());

@freezed
class RepostListEntity with _$RepostListEntity {
  const factory RepostListEntity({
    List<String>? list,
  }) = _RepostListEntity;

  factory RepostListEntity.fromJson(Map<String, dynamic> json) =>
      _$RepostListEntityFromJson(json);
}
