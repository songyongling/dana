// To parse this JSON data, do
//
//     final messageInteractListEntity = messageInteractListEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'message_interact_list_entity.freezed.dart';
part 'message_interact_list_entity.g.dart';

MessageInteractListEntity messageInteractListEntityFromJson(String str) => MessageInteractListEntity.fromJson(json.decode(str));

String messageInteractListEntityToJson(MessageInteractListEntity data) => json.encode(data.toJson());

@freezed
class MessageInteractListEntity with _$MessageInteractListEntity {
  const factory MessageInteractListEntity({
    List<Datum>? data,
    String? page,
    String? lastPage,
  }) = _MessageInteractListEntity;

  factory MessageInteractListEntity.fromJson(Map<String, dynamic> json) => _$MessageInteractListEntityFromJson(json);
}

@freezed
class Datum with _$Datum {
  const factory Datum({
    String? type,
    @JsonKey(name: 'created_at') String? createdAt,
    String? did,
    Content? content,
    String? fuid,
    String? nickname,
    @JsonKey(name: 'head_img') String? headImg,
    String? commen,
  }) = _Datum;

  factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);
}

@freezed
class Content with _$Content {
  const factory Content({
    String? msg,
    List<PicList>? picList,
  }) = _Content;

  factory Content.fromJson(Map<String, dynamic> json) => _$ContentFromJson(json);
}

@freezed
class PicList with _$PicList {
  const factory PicList({
    String? url,
    String? status,
    String? size,
    String? width,
    String? height,
  }) = _PicList;

  factory PicList.fromJson(Map<String, dynamic> json) => _$PicListFromJson(json);
}
