// To parse this JSON data, do
//
//     final tabRoomBannerEntity = tabRoomBannerEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'tab_room_banner_entity.freezed.dart';
part 'tab_room_banner_entity.g.dart';

TabRoomBannerEntity tabRoomBannerEntityFromJson(String str) => TabRoomBannerEntity.fromJson(json.decode(str));

String tabRoomBannerEntityToJson(TabRoomBannerEntity data) => json.encode(data.toJson());

@freezed
class TabRoomBannerEntity with _$TabRoomBannerEntity {
  const factory TabRoomBannerEntity({
    List<TabRoomBannerListEntity>? list,
  }) = _TabRoomBannerEntity;

  factory TabRoomBannerEntity.fromJson(Map<String, dynamic> json) => _$TabRoomBannerEntityFromJson(json);
}

@freezed
class TabRoomBannerListEntity with _$TabRoomBannerListEntity {
  const factory TabRoomBannerListEntity({
    int? id,
    int? type,
    ///1顶部 2中部 3尾部
    int? position,
    int? startTm,
    int? endTm,
    BodyEntity? bodyMap,
  }) = _TabRoomBannerListEntity;

  factory TabRoomBannerListEntity.fromJson(Map<String, dynamic> json) => _$TabRoomBannerListEntityFromJson(json);
}

@freezed
class BodyEntity with _$BodyEntity {
  const factory BodyEntity({
    String? banner,
    String? h5url,
    String? title,
    String? skip_url,
    String? skip_type,
  }) = _BodyEntity;

  factory BodyEntity.fromJson(Map<String, dynamic> json) => _$BodyEntityFromJson(json);
}
