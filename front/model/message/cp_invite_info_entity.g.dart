// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cp_invite_info_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CpInviteInfoEntityImpl _$$CpInviteInfoEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$CpInviteInfoEntityImpl(
      id: json['id'] as String?,
      userInfo: json['user_info'] == null
          ? null
          : Info.fromJson(json['user_info'] as Map<String, dynamic>),
      oppositeInfo: json['opposite_info'] == null
          ? null
          : Info.fromJson(json['opposite_info'] as Map<String, dynamic>),
      type: json['type'] as String?,
      typeFormat: json['type_format'] as String?,
    );

Map<String, dynamic> _$$CpInviteInfoEntityImplToJson(
        _$CpInviteInfoEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_info': instance.userInfo,
      'opposite_info': instance.oppositeInfo,
      'type': instance.type,
      'type_format': instance.typeFormat,
    };

_$InfoImpl _$$InfoImplFromJson(Map<String, dynamic> json) => _$InfoImpl(
      uid: json['uid'] as String?,
      nickname: json['nickname'] as String?,
      headImg: json['head_img'] as String?,
      sex: json['sex'] as String?,
      desc: json['desc'] as String?,
    );

Map<String, dynamic> _$$InfoImplToJson(_$InfoImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'nickname': instance.nickname,
      'head_img': instance.headImg,
      'sex': instance.sex,
      'desc': instance.desc,
    };
