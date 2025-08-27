// To parse this JSON data, do
//
//     final messageNewPersonEntity = messageNewPersonEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'message_new_person_entity.freezed.dart';

part 'message_new_person_entity.g.dart';

MessageNewPersonEntity messageNewPersonEntityFromJson(String str) =>
    MessageNewPersonEntity.fromJson(json.decode(str));

String messageNewPersonEntityToJson(MessageNewPersonEntity data) =>
    json.encode(data.toJson());

@freezed
class MessageNewPersonEntity with _$MessageNewPersonEntity {
  const factory MessageNewPersonEntity({
    String? page,
    String? lastPage,
    List<Content>? content,
  }) = _MessageNewPersonEntity;

  factory MessageNewPersonEntity.fromJson(Map<String, dynamic> json) =>
      _$MessageNewPersonEntityFromJson(json);
}

@freezed
class Content with _$Content {
  const factory Content({
    String? uid,
    String? nickname,
    @JsonKey(name: 'head_img') String? headImg,
    String? sex,
    String? coinrank,
  }) = _Content;

  factory Content.fromJson(Map<String, dynamic> json) =>
      _$ContentFromJson(json);
}
