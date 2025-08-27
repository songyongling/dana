// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_new_person_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MessageNewPersonEntityImpl _$$MessageNewPersonEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$MessageNewPersonEntityImpl(
      page: json['page'] as String?,
      lastPage: json['lastPage'] as String?,
      content: (json['content'] as List<dynamic>?)
          ?.map((e) => Content.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$MessageNewPersonEntityImplToJson(
        _$MessageNewPersonEntityImpl instance) =>
    <String, dynamic>{
      'page': instance.page,
      'lastPage': instance.lastPage,
      'content': instance.content,
    };

_$ContentImpl _$$ContentImplFromJson(Map<String, dynamic> json) =>
    _$ContentImpl(
      uid: json['uid'] as String?,
      nickname: json['nickname'] as String?,
      headImg: json['head_img'] as String?,
      sex: json['sex'] as String?,
      coinrank: json['coinrank'] as String?,
    );

Map<String, dynamic> _$$ContentImplToJson(_$ContentImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'nickname': instance.nickname,
      'head_img': instance.headImg,
      'sex': instance.sex,
      'coinrank': instance.coinrank,
    };
