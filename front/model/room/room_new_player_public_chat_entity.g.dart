// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_new_player_public_chat_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomNewPlayerPublicChatEntityImpl
    _$$RoomNewPlayerPublicChatEntityImplFromJson(Map<String, dynamic> json) =>
        _$RoomNewPlayerPublicChatEntityImpl(
          userInfo: json['userInfo'] == null
              ? null
              : UserInfo.fromJson(json['userInfo'] as Map<String, dynamic>),
          type: json['type'] as String?,
        );

Map<String, dynamic> _$$RoomNewPlayerPublicChatEntityImplToJson(
        _$RoomNewPlayerPublicChatEntityImpl instance) =>
    <String, dynamic>{
      'userInfo': instance.userInfo,
      'type': instance.type,
    };

_$UserInfoImpl _$$UserInfoImplFromJson(Map<String, dynamic> json) =>
    _$UserInfoImpl(
      headImg: json['head_img'] as String?,
      nickname: json['nickname'] as String?,
      uid: json['uid'] as String?,
    );

Map<String, dynamic> _$$UserInfoImplToJson(_$UserInfoImpl instance) =>
    <String, dynamic>{
      'head_img': instance.headImg,
      'nickname': instance.nickname,
      'uid': instance.uid,
    };
