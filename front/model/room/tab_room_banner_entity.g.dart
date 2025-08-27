// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tab_room_banner_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TabRoomBannerEntityImpl _$$TabRoomBannerEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$TabRoomBannerEntityImpl(
      list: (json['list'] as List<dynamic>?)
          ?.map((e) =>
              TabRoomBannerListEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TabRoomBannerEntityImplToJson(
        _$TabRoomBannerEntityImpl instance) =>
    <String, dynamic>{
      'list': instance.list,
    };

_$TabRoomBannerListEntityImpl _$$TabRoomBannerListEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$TabRoomBannerListEntityImpl(
      id: (json['id'] as num?)?.toInt(),
      type: (json['type'] as num?)?.toInt(),
      position: (json['position'] as num?)?.toInt(),
      startTm: (json['startTm'] as num?)?.toInt(),
      endTm: (json['endTm'] as num?)?.toInt(),
      bodyMap: json['bodyMap'] == null
          ? null
          : BodyEntity.fromJson(json['bodyMap'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$TabRoomBannerListEntityImplToJson(
        _$TabRoomBannerListEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'position': instance.position,
      'startTm': instance.startTm,
      'endTm': instance.endTm,
      'bodyMap': instance.bodyMap,
    };

_$BodyEntityImpl _$$BodyEntityImplFromJson(Map<String, dynamic> json) =>
    _$BodyEntityImpl(
      banner: json['banner'] as String?,
      h5url: json['h5url'] as String?,
      title: json['title'] as String?,
      skip_url: json['skip_url'] as String?,
      skip_type: json['skip_type'] as String?,
    );

Map<String, dynamic> _$$BodyEntityImplToJson(_$BodyEntityImpl instance) =>
    <String, dynamic>{
      'banner': instance.banner,
      'h5url': instance.h5url,
      'title': instance.title,
      'skip_url': instance.skip_url,
      'skip_type': instance.skip_type,
    };
