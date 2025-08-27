// To parse this JSON data, do
//
//     final systemMessageEntity = systemMessageEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'system_message_entity.freezed.dart';
part 'system_message_entity.g.dart';

SystemMessageEntity systemMessageEntityFromJson(String str) => SystemMessageEntity.fromJson(json.decode(str));

String systemMessageEntityToJson(SystemMessageEntity data) => json.encode(data.toJson());

@freezed
class SystemMessageEntity with _$SystemMessageEntity {
  const factory SystemMessageEntity({
    String? cover,
    String? title,
    String? desc,
    String? url,
  }) = _SystemMessageEntity;

  factory SystemMessageEntity.fromJson(Map<String, dynamic> json) => _$SystemMessageEntityFromJson(json);
}
