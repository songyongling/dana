// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_agora_token_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomAgoraTokenEntityImpl _$$RoomAgoraTokenEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomAgoraTokenEntityImpl(
      uid: json['uid'] as String?,
      channel: json['channel'] as String?,
      token: json['token'] as String?,
      expire: json['expire'] as String?,
    );

Map<String, dynamic> _$$RoomAgoraTokenEntityImplToJson(
        _$RoomAgoraTokenEntityImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'channel': instance.channel,
      'token': instance.token,
      'expire': instance.expire,
    };
