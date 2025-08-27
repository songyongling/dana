// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moments_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MomentsListEntityImpl _$$MomentsListEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$MomentsListEntityImpl(
      self: json['self'] as String?,
      page: json['page'] as String?,
      totalPage: json['totalPage'] as String?,
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => ListElement.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$MomentsListEntityImplToJson(
        _$MomentsListEntityImpl instance) =>
    <String, dynamic>{
      'self': instance.self,
      'page': instance.page,
      'totalPage': instance.totalPage,
      'list': instance.list,
    };

_$ListElementImpl _$$ListElementImplFromJson(Map<String, dynamic> json) =>
    _$ListElementImpl(
      id: json['id'] as String?,
      uid: json['uid'] as String?,
      priv: json['priv'] as String?,
      content: json['content'] == null
          ? null
          : Content.fromJson(json['content'] as Map<String, dynamic>),
      commentNum: json['comment_num'] as String?,
      likeNum: json['like_num'] as String?,
      ip: json['ip'] as String?,
      sort: json['sort'] as String?,
      dynamicStatus: json['dynamic_status'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      isLive: json['is_live'] as String?,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      sex: json['sex'] as String?,
      isLike: json['is_like'] as String?,
      isFollow: json['is_follow'] as String?,
    );

Map<String, dynamic> _$$ListElementImplToJson(_$ListElementImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'uid': instance.uid,
      'priv': instance.priv,
      'content': instance.content,
      'comment_num': instance.commentNum,
      'like_num': instance.likeNum,
      'ip': instance.ip,
      'sort': instance.sort,
      'dynamic_status': instance.dynamicStatus,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'is_live': instance.isLive,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'sex': instance.sex,
      'is_like': instance.isLike,
      'is_follow': instance.isFollow,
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
