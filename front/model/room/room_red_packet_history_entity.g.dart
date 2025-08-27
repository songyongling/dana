// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_red_packet_history_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomRedPacketHistoryEntityImpl _$$RoomRedPacketHistoryEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomRedPacketHistoryEntityImpl(
      count: json['count'] as String?,
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => ListElement.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RoomRedPacketHistoryEntityImplToJson(
        _$RoomRedPacketHistoryEntityImpl instance) =>
    <String, dynamic>{
      'count': instance.count,
      'list': instance.list,
    };

_$ListElementImpl _$$ListElementImplFromJson(Map<String, dynamic> json) =>
    _$ListElementImpl(
      id: json['id'] as String?,
      rid: json['rid'] as String?,
      uid: json['uid'] as String?,
      num: json['num'] as String?,
      moneyCoin: json['money_coin'] as String?,
      receiveAt: json['receive_at'] as String?,
      expireAt: json['expire_at'] as String?,
      createdAt: json['created_at'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$$ListElementImplToJson(_$ListElementImpl instance) =>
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
    };
