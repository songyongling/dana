// To parse this JSON data, do
//
//     final rankKeepListEntity = rankKeepListEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'rank_keep_list_entity.freezed.dart';

part 'rank_keep_list_entity.g.dart';

RankKeepListEntity rankKeepListEntityFromJson(String str) =>
    RankKeepListEntity.fromJson(json.decode(str));

String rankKeepListEntityToJson(RankKeepListEntity data) =>
    json.encode(data.toJson());

@freezed
class RankKeepListEntity with _$RankKeepListEntity {
  const factory RankKeepListEntity({
    List<ListElement>? list,
  }) = _RankKeepListEntity;

  factory RankKeepListEntity.fromJson(Map<String, dynamic> json) =>
      _$RankKeepListEntityFromJson(json);
}

@freezed
class ListElement with _$ListElement {
  const factory ListElement({
    String? rid,
    @JsonKey(name: "r_nickname") String? rNickname,
    String? uid,
    @JsonKey(name: "u_nickname") String? uNickname,
    @JsonKey(name: "u_avatar") String? uAvatar,
    String? tuid,
    @JsonKey(name: "t_nickname") String? tNickname,
    @JsonKey(name: "t_avatar") String? tAvatar,
    @JsonKey(name: "gift_name") String? giftName,
    @JsonKey(name: "gift_img") String? giftImg,
    @JsonKey(name: "gift_num") String? giftNum,
    @JsonKey(name: "in_room") String? inRoom,
  }) = _ListElement;

  factory ListElement.fromJson(Map<String, dynamic> json) =>
      _$ListElementFromJson(json);
}
