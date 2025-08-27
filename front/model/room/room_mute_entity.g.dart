// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_mute_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomMuteEntityImpl _$$RoomMuteEntityImplFromJson(Map<String, dynamic> json) =>
    _$RoomMuteEntityImpl(
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => ListElement.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RoomMuteEntityImplToJson(
        _$RoomMuteEntityImpl instance) =>
    <String, dynamic>{
      'list': instance.list,
    };

_$ListElementImpl _$$ListElementImplFromJson(Map<String, dynamic> json) =>
    _$ListElementImpl(
      uid: json['uid'] as String?,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      sex: json['sex'] as String?,
    );

Map<String, dynamic> _$$ListElementImplToJson(_$ListElementImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'sex': instance.sex,
    };
