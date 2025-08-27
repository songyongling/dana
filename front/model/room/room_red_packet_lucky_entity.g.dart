// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_red_packet_lucky_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomRedPacketLuckyEntityImpl _$$RoomRedPacketLuckyEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomRedPacketLuckyEntityImpl(
      id: json['id'] as String?,
      rid: json['rid'] as String?,
      redId: json['red_id'] as String?,
      uid: json['uid'] as String?,
      num: json['num'] as String?,
      moneyCoin: json['money_coin'] as String?,
      createdAt: json['created_at'] as String?,
      nickname: json['nickname'] as String?,
      headImg: json['head_img'] as String?,
    );

Map<String, dynamic> _$$RoomRedPacketLuckyEntityImplToJson(
        _$RoomRedPacketLuckyEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'rid': instance.rid,
      'red_id': instance.redId,
      'uid': instance.uid,
      'num': instance.num,
      'money_coin': instance.moneyCoin,
      'created_at': instance.createdAt,
      'nickname': instance.nickname,
      'head_img': instance.headImg,
    };
