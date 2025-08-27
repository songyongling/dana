// To parse this JSON data, do
//
//     final tipMessageEntity = tipMessageEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'tip_message_entity.freezed.dart';
part 'tip_message_entity.g.dart';

TipMessageEntity tipMessageEntityFromJson(String str) => TipMessageEntity.fromJson(json.decode(str));

String tipMessageEntityToJson(TipMessageEntity data) => json.encode(data.toJson());

@freezed
class TipMessageEntity with _$TipMessageEntity {
  const factory TipMessageEntity({
    String? msg,
  }) = _TipMessageEntity;

  factory TipMessageEntity.fromJson(Map<String, dynamic> json) => _$TipMessageEntityFromJson(json);
}
