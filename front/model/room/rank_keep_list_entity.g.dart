// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rank_keep_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RankKeepListEntityImpl _$$RankKeepListEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RankKeepListEntityImpl(
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => ListElement.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RankKeepListEntityImplToJson(
        _$RankKeepListEntityImpl instance) =>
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
      inRoom: json['in_room'] as String?,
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
      'in_room': instance.inRoom,
    };
