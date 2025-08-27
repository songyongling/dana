// To parse this JSON data, do
//
//     final momentsDetailEntity = momentsDetailEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'moments_detail_entity.freezed.dart';

part 'moments_detail_entity.g.dart';

MomentsDetailEntity momentsDetailEntityFromJson(String str) =>
    MomentsDetailEntity.fromJson(json.decode(str));

String momentsDetailEntityToJson(MomentsDetailEntity data) =>
    json.encode(data.toJson());

@freezed
class MomentsDetailEntity with _$MomentsDetailEntity {
  const factory MomentsDetailEntity({
    Info? info,
    // @deprecated @JsonKey(name: "comment_list") List<CommentList>? commentList,
    @JsonKey(name: "is_follow") String? isFollow,
    @JsonKey(name: "is_live") String? isLive,
    @JsonKey(name: "is_like") String? isLike,
  }) = _MomentsDetailEntity;

  factory MomentsDetailEntity.fromJson(Map<String, dynamic> json) =>
      _$MomentsDetailEntityFromJson(json);
}

@freezed
class Info with _$Info {
  const factory Info({
    String? id,
    String? uid,
    String? priv,
    Content? content,
    @JsonKey(name: "comment_num") String? commentNum,
    @JsonKey(name: "like_num") String? likeNum,
    String? ip,
    String? sort,
    @JsonKey(name: "dynamic_status") String? dynamicStatus,
    @JsonKey(name: "created_at") String? createdAt,
    @JsonKey(name: "updated_at") String? updatedAt,
    String? nickname,
    String? avatar,
  }) = _Info;

  factory Info.fromJson(Map<String, dynamic> json) => _$InfoFromJson(json);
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

List<CommentList> commentListFromJson(var str) =>
    List<CommentList>.from(str.map((x) => CommentList.fromJson(x)));

String commentListToJson(List<CommentList> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

@Freezed(makeCollectionsUnmodifiable: false)
class CommentListEntity with _$CommentListEntity {
  const factory CommentListEntity({
    @JsonKey(name: "comment_list") List<CommentList>? commentList,
    @JsonKey(name: "comment_total_page") String? commentTotalPage,
  }) = _CommentListEntity;

  factory CommentListEntity.fromJson(Map<String, dynamic> json) =>
      _$CommentListEntityFromJson(json);
}

@Freezed(makeCollectionsUnmodifiable: false)
class CommentList with _$CommentList {
  const factory CommentList({
    String? id,
    @JsonKey(name: "dynamic_id") String? dynamicId,
    String? uid,
    String? content,
    @JsonKey(name: "created_at") String? createdAt,
    String? nickname,
    String? avatar,
  }) = _CommentList;

  factory CommentList.fromJson(Map<String, dynamic> json) =>
      _$CommentListFromJson(json);
}
