// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_red_packet_receive_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomRedPacketReceiveEntityImpl _$$RoomRedPacketReceiveEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomRedPacketReceiveEntityImpl(
      rid: json['rid'] as String?,
      redId: json['red_id'] as String?,
      uid: json['uid'] as String?,
      num: json['num'] as String?,
      moneyCoin: json['money_coin'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      isReceive: json['is_receive'] as String?,
    );

Map<String, dynamic> _$$RoomRedPacketReceiveEntityImplToJson(
        _$RoomRedPacketReceiveEntityImpl instance) =>
    <String, dynamic>{
      'rid': instance.rid,
      'red_id': instance.redId,
      'uid': instance.uid,
      'num': instance.num,
      'money_coin': instance.moneyCoin,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'is_receive': instance.isReceive,
    };
