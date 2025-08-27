// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_red_packet_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomRedPacketEntityImpl _$$RoomRedPacketEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomRedPacketEntityImpl(
      serviceTime: json['serviceTime'] as String?,
      list: (json['list'] as List<dynamic>?)
          ?.map((e) =>
              RoomRedPacketListElement.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RoomRedPacketEntityImplToJson(
        _$RoomRedPacketEntityImpl instance) =>
    <String, dynamic>{
      'serviceTime': instance.serviceTime,
      'list': instance.list,
    };

_$RoomRedPacketListElementImpl _$$RoomRedPacketListElementImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomRedPacketListElementImpl(
      id: json['id'] as String?,
      rid: json['rid'] as String?,
      uid: json['uid'] as String?,
      num: json['num'] as String?,
      nickname: json['nickname'] as String?,
      headImg: json['head_img'] as String?,
      moneyCoin: json['money_coin'] as String?,
      receiveAt: json['receive_at'] as String?,
      expireAt: json['expire_at'] as String?,
      createdAt: json['created_at'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$$RoomRedPacketListElementImplToJson(
        _$RoomRedPacketListElementImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'rid': instance.rid,
      'uid': instance.uid,
      'num': instance.num,
      'nickname': instance.nickname,
      'head_img': instance.headImg,
      'money_coin': instance.moneyCoin,
      'receive_at': instance.receiveAt,
      'expire_at': instance.expireAt,
      'created_at': instance.createdAt,
      'status': instance.status,
    };
