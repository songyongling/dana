// To parse this JSON data, do
//
//     final userSearchEntity = userSearchEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'user_search_entity.freezed.dart';
part 'user_search_entity.g.dart';

UserSearchEntity userSearchEntityFromJson(String str) => UserSearchEntity.fromJson(json.decode(str));

String userSearchEntityToJson(UserSearchEntity data) => json.encode(data.toJson());

@freezed
class UserSearchEntity with _$UserSearchEntity {
  const factory UserSearchEntity({
    List<RoomListElement>? roomList,
    List<RoomListElement>? userList,
    int? page,
    int? totalPage,
  }) = _UserSearchEntity;

  factory UserSearchEntity.fromJson(Map<String, dynamic> json) => _$UserSearchEntityFromJson(json);
}

@freezed
class RoomListElement with _$RoomListElement {
  const factory RoomListElement({
    int? id,
    String? userId,
    String? danaId,
    String? username,
    String? nickname,
    String? email,
    String? avatar,
    int? sex,
    String? birthday,
    int? status,
    String? origin,
    String? desc,
    int? createdAt,
    int? updatedAt,
    String? rid,
    String? uid,
    String? title,
    int? coinall,
    String? coinrank,
    int? level,
    int? beautyUid,
    int? score,
    int? nobleLevel,
    String? headImgNormal,
    String? headImg,
    int? coin,
    double? diamond,
    int? nextLevelNum,
    int? avatarFrameDressConfigId,
    int? bubbleDressConfigId,
    int? thisLevelNum,
    int? rankLevel,
    String? avatarFrame,
    String? titleFrame,
    int? userType,
    Tags? tags,
    int? fansNum,
  }) = _RoomListElement;

  factory RoomListElement.fromJson(Map<String, dynamic> json) => _$RoomListElementFromJson(json);
}

@freezed
class Tags with _$Tags {
  const factory Tags({
    String? name,
    String? color,
    String? nameIcon,
  }) = _Tags;

  factory Tags.fromJson(Map<String, dynamic> json) => _$TagsFromJson(json);
}
