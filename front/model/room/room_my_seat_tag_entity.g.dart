// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_my_seat_tag_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomMySeatTagEntityImpl _$$RoomMySeatTagEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomMySeatTagEntityImpl(
      con: json['con'] == null
          ? null
          : Con.fromJson(json['con'] as Map<String, dynamic>),
      styleAry: (json['styleAry'] as List<dynamic>?)
          ?.map((e) => StyleAry.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RoomMySeatTagEntityImplToJson(
        _$RoomMySeatTagEntityImpl instance) =>
    <String, dynamic>{
      'con': instance.con,
      'styleAry': instance.styleAry,
    };

_$ConImpl _$$ConImplFromJson(Map<String, dynamic> json) => _$ConImpl(
      msg: json['msg'] as String?,
      styleId: json['style_id'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$$ConImplToJson(_$ConImpl instance) => <String, dynamic>{
      'msg': instance.msg,
      'style_id': instance.styleId,
      'status': instance.status,
    };

_$StyleAryImpl _$$StyleAryImplFromJson(Map<String, dynamic> json) =>
    _$StyleAryImpl(
      id: json['id'] as String?,
      img: json['img'] as String?,
      expire: json['expire'] as String?,
    );

Map<String, dynamic> _$$StyleAryImplToJson(_$StyleAryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'img': instance.img,
      'expire': instance.expire,
    };
