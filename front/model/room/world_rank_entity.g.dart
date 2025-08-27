// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'world_rank_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorldRankEntityImpl _$$WorldRankEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$WorldRankEntityImpl(
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => ListElement.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$WorldRankEntityImplToJson(
        _$WorldRankEntityImpl instance) =>
    <String, dynamic>{
      'list': instance.list,
    };

_$ListElementImpl _$$ListElementImplFromJson(Map<String, dynamic> json) =>
    _$ListElementImpl(
      rid: json['rid'] as String?,
      rNickname: json['r_nickname'] as String?,
      uid: json['uid'] as String?,
      uNickname: json['u_nickname'] as String?,
      uAvatar: json['u_avatar'] as String?,
      tuid: json['tuid'] as String?,
      tNickname: json['t_nickname'] as String?,
      tAvatar: json['t_avatar'] as String?,
      giftName: json['gift_name'] as String?,
      giftImg: json['gift_img'] as String?,
      giftNum: json['gift_num'] as String?,
      createdAt: json['created_at'] as String?,
      type: json['type'] as String?,
      inRoom: json['in_room'] as String?,
      nobleLevelName: json['nobleLevelName'] as String?,
      nobleLevel: json['nobleLevel'] as String?,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$$ListElementImplToJson(_$ListElementImpl instance) =>
    <String, dynamic>{
      'rid': instance.rid,
      'r_nickname': instance.rNickname,
      'uid': instance.uid,
      'u_nickname': instance.uNickname,
      'u_avatar': instance.uAvatar,
      'tuid': instance.tuid,
      't_nickname': instance.tNickname,
      't_avatar': instance.tAvatar,
      'gift_name': instance.giftName,
      'gift_img': instance.giftImg,
      'gift_num': instance.giftNum,
      'created_at': instance.createdAt,
      'type': instance.type,
      'in_room': instance.inRoom,
      'nobleLevelName': instance.nobleLevelName,
      'nobleLevel': instance.nobleLevel,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
    };
