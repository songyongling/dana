// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_interact_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MessageInteractListEntityImpl _$$MessageInteractListEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$MessageInteractListEntityImpl(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: json['page'] as String?,
      lastPage: json['lastPage'] as String?,
    );

Map<String, dynamic> _$$MessageInteractListEntityImplToJson(
        _$MessageInteractListEntityImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'page': instance.page,
      'lastPage': instance.lastPage,
    };

_$DatumImpl _$$DatumImplFromJson(Map<String, dynamic> json) => _$DatumImpl(
      type: json['type'] as String?,
      createdAt: json['created_at'] as String?,
      did: json['did'] as String?,
      content: json['content'] == null
          ? null
          : Content.fromJson(json['content'] as Map<String, dynamic>),
      fuid: json['fuid'] as String?,
      nickname: json['nickname'] as String?,
      headImg: json['head_img'] as String?,
      commen: json['commen'] as String?,
    );

Map<String, dynamic> _$$DatumImplToJson(_$DatumImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'created_at': instance.createdAt,
      'did': instance.did,
      'content': instance.content,
      'fuid': instance.fuid,
      'nickname': instance.nickname,
      'head_img': instance.headImg,
      'commen': instance.commen,
    };

_$ContentImpl _$$ContentImplFromJson(Map<String, dynamic> json) =>
    _$ContentImpl(
      msg: json['msg'] as String?,
      picList: (json['picList'] as List<dynamic>?)
          ?.map((e) => PicList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ContentImplToJson(_$ContentImpl instance) =>
    <String, dynamic>{
      'msg': instance.msg,
      'picList': instance.picList,
    };

_$PicListImpl _$$PicListImplFromJson(Map<String, dynamic> json) =>
    _$PicListImpl(
      url: json['url'] as String?,
      status: json['status'] as String?,
      size: json['size'] as String?,
      width: json['width'] as String?,
      height: json['height'] as String?,
    );

Map<String, dynamic> _$$PicListImplToJson(_$PicListImpl instance) =>
    <String, dynamic>{
      'url': instance.url,
      'status': instance.status,
      'size': instance.size,
      'width': instance.width,
      'height': instance.height,
    };
