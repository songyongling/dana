// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_pk_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomPkEntityImpl _$$RoomPkEntityImplFromJson(Map<String, dynamic> json) =>
    _$RoomPkEntityImpl(
      rid: json['rid'] as String?,
      type: json['type'] as String?,
      status: json['status'] as String?,
      desc: json['desc'] as String?,
      endTime: json['endTime'] as String?,
      win: json['win'] as String?,
      leftIntegral: json['leftIntegral'] as String?,
      rightIntegral: json['rightIntegral'] as String?,
      integral: (json['integral'] as List<dynamic>?)
          ?.map((e) => Integral.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RoomPkEntityImplToJson(_$RoomPkEntityImpl instance) =>
    <String, dynamic>{
      'rid': instance.rid,
      'type': instance.type,
      'status': instance.status,
      'desc': instance.desc,
      'endTime': instance.endTime,
      'win': instance.win,
      'leftIntegral': instance.leftIntegral,
      'rightIntegral': instance.rightIntegral,
      'integral': instance.integral,
    };

_$IntegralImpl _$$IntegralImplFromJson(Map<String, dynamic> json) =>
    _$IntegralImpl(
      seat: json['seat'] as String?,
      integral: json['integral'] as String?,
    );

Map<String, dynamic> _$$IntegralImplToJson(_$IntegralImpl instance) =>
    <String, dynamic>{
      'seat': instance.seat,
      'integral': instance.integral,
    };
