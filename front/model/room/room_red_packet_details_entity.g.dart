// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_red_packet_details_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomRedPacketDetailsEntityImpl _$$RoomRedPacketDetailsEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomRedPacketDetailsEntityImpl(
      id: json['id'] as String?,
      rid: json['rid'] as String?,
      uid: json['uid'] as String?,
      num: json['num'] as String?,
      moneyCoin: json['money_coin'] as String?,
      receiveAt: json['receive_at'] as String?,
      expireAt: json['expire_at'] as String?,
      createdAt: json['created_at'] as String?,
      status: json['status'] as String?,
      nickname: json['nickname'] as String?,
      headImg: json['head_img'] as String?,
      serviceTime: json['serviceTime'] as String?,
    );

Map<String, dynamic> _$$RoomRedPacketDetailsEntityImplToJson(
        _$RoomRedPacketDetailsEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'rid': instance.rid,
      'uid': instance.uid,
      'num': instance.num,
      'money_coin': instance.moneyCoin,
      'receive_at': instance.receiveAt,
      'expire_at': instance.expireAt,
      'created_at': instance.createdAt,
      'status': instance.status,
      'nickname': instance.nickname,
      'head_img': instance.headImg,
      'serviceTime': instance.serviceTime,
    };
