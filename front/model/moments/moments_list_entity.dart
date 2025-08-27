// To parse this JSON data, do
//
//     final momentsListEntity = momentsListEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'moments_list_entity.freezed.dart';

part 'moments_list_entity.g.dart';

MomentsListEntity momentsListEntityFromJson(String str) =>
    MomentsListEntity.fromJson(json.decode(str));

String momentsListEntityToJson(MomentsListEntity data) =>
    json.encode(data.toJson());

@freezed
class MomentsListEntity with _$MomentsListEntity {
  const factory MomentsListEntity({
    String? self,
    String? page,
    String? totalPage,
    List<ListElement>? list,
  }) = _MomentsListEntity;

  factory MomentsListEntity.fromJson(Map<String, dynamic> json) =>
      _$MomentsListEntityFromJson(json);
}

@freezed
class ListElement with _$ListElement {
  const factory ListElement({
    String? id,
    String? uid,
    String? priv,
    Content? content,
    @JsonKey(name: 'comment_num') String? commentNum,
    @JsonKey(name: 'like_num') String? likeNum,
    String? ip,
    String? sort,
    @JsonKey(name: 'dynamic_status') String? dynamicStatus,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
    @JsonKey(name: 'is_live') String? isLive,
    String? nickname,
    String? avatar,
    String? sex,
    @JsonKey(name: 'is_like') String? isLike,
    @JsonKey(name: 'is_follow') String? isFollow,
  }) = _ListElement;

  factory ListElement.fromJson(Map<String, dynamic> json) =>
      _$ListElementFromJson(json);
}

@freezed
class Content with _$Content {
  const factory Content({
    String? msg,
    List<PicList>? picList,
  }) = _Content;

  factory Content.fromJson(Map<String, dynamic> json) =>
      _$ContentFromJson(json);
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

  factory PicList.fromJson(Map<String, dynamic> json) =>
      _$PicListFromJson(json);
}
