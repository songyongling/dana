// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moments_detail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MomentsDetailEntityImpl _$$MomentsDetailEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$MomentsDetailEntityImpl(
      info: json['info'] == null
          ? null
          : Info.fromJson(json['info'] as Map<String, dynamic>),
      isFollow: json['is_follow'] as String?,
      isLive: json['is_live'] as String?,
      isLike: json['is_like'] as String?,
    );

Map<String, dynamic> _$$MomentsDetailEntityImplToJson(
        _$MomentsDetailEntityImpl instance) =>
    <String, dynamic>{
      'info': instance.info,
      'is_follow': instance.isFollow,
      'is_live': instance.isLive,
      'is_like': instance.isLike,
    };

_$InfoImpl _$$InfoImplFromJson(Map<String, dynamic> json) => _$InfoImpl(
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
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$$InfoImplToJson(_$InfoImpl instance) =>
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
      'nickname': instance.nickname,
      'avatar': instance.avatar,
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

_$CommentListEntityImpl _$$CommentListEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$CommentListEntityImpl(
      commentList: (json['comment_list'] as List<dynamic>?)
          ?.map((e) => CommentList.fromJson(e as Map<String, dynamic>))
          .toList(),
      commentTotalPage: json['comment_total_page'] as String?,
    );

Map<String, dynamic> _$$CommentListEntityImplToJson(
        _$CommentListEntityImpl instance) =>
    <String, dynamic>{
      'comment_list': instance.commentList,
      'comment_total_page': instance.commentTotalPage,
    };

_$CommentListImpl _$$CommentListImplFromJson(Map<String, dynamic> json) =>
    _$CommentListImpl(
      id: json['id'] as String?,
      dynamicId: json['dynamic_id'] as String?,
      uid: json['uid'] as String?,
      content: json['content'] as String?,
      createdAt: json['created_at'] as String?,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$$CommentListImplToJson(_$CommentListImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'dynamic_id': instance.dynamicId,
      'uid': instance.uid,
      'content': instance.content,
      'created_at': instance.createdAt,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
    };
