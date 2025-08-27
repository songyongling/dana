// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_top_noti_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomTopNotiEntityImpl _$$RoomTopNotiEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomTopNotiEntityImpl(
      msg: json['msg'] as String?,
      propId: json['propId'] as String?,
      preform: json['preform'] == null
          ? null
          : Preform.fromJson(json['preform'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$RoomTopNotiEntityImplToJson(
        _$RoomTopNotiEntityImpl instance) =>
    <String, dynamic>{
      'msg': instance.msg,
      'propId': instance.propId,
      'preform': instance.preform,
    };

_$PreformImpl _$$PreformImplFromJson(Map<String, dynamic> json) =>
    _$PreformImpl(
      baseMap: json['baseMap'] as String?,
      wide: json['wide'] as String?,
      height: json['height'] as String?,
    );

Map<String, dynamic> _$$PreformImplToJson(_$PreformImpl instance) =>
    <String, dynamic>{
      'baseMap': instance.baseMap,
      'wide': instance.wide,
      'height': instance.height,
    };
