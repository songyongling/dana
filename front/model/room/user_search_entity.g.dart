// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_search_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserSearchEntityImpl _$$UserSearchEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$UserSearchEntityImpl(
      roomList: (json['roomList'] as List<dynamic>?)
          ?.map((e) => RoomListElement.fromJson(e as Map<String, dynamic>))
          .toList(),
      userList: (json['userList'] as List<dynamic>?)
          ?.map((e) => RoomListElement.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num?)?.toInt(),
      totalPage: (json['totalPage'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$UserSearchEntityImplToJson(
        _$UserSearchEntityImpl instance) =>
    <String, dynamic>{
      'roomList': instance.roomList,
      'userList': instance.userList,
      'page': instance.page,
      'totalPage': instance.totalPage,
    };

_$RoomListElementImpl _$$RoomListElementImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomListElementImpl(
      id: (json['id'] as num?)?.toInt(),
      userId: json['userId'] as String?,
      danaId: json['danaId'] as String?,
      username: json['username'] as String?,
      nickname: json['nickname'] as String?,
      email: json['email'] as String?,
      avatar: json['avatar'] as String?,
      sex: (json['sex'] as num?)?.toInt(),
      birthday: json['birthday'] as String?,
      status: (json['status'] as num?)?.toInt(),
      origin: json['origin'] as String?,
      desc: json['desc'] as String?,
      createdAt: (json['createdAt'] as num?)?.toInt(),
      updatedAt: (json['updatedAt'] as num?)?.toInt(),
      rid: json['rid'] as String?,
      uid: json['uid'] as String?,
      title: json['title'] as String?,
      coinall: (json['coinall'] as num?)?.toInt(),
      coinrank: json['coinrank'] as String?,
      level: (json['level'] as num?)?.toInt(),
      beautyUid: (json['beautyUid'] as num?)?.toInt(),
      score: (json['score'] as num?)?.toInt(),
      nobleLevel: (json['nobleLevel'] as num?)?.toInt(),
      headImgNormal: json['headImgNormal'] as String?,
      headImg: json['headImg'] as String?,
      coin: (json['coin'] as num?)?.toInt(),
      diamond: (json['diamond'] as num?)?.toDouble(),
      nextLevelNum: (json['nextLevelNum'] as num?)?.toInt(),
      avatarFrameDressConfigId:
          (json['avatarFrameDressConfigId'] as num?)?.toInt(),
      bubbleDressConfigId: (json['bubbleDressConfigId'] as num?)?.toInt(),
      thisLevelNum: (json['thisLevelNum'] as num?)?.toInt(),
      rankLevel: (json['rankLevel'] as num?)?.toInt(),
      avatarFrame: json['avatarFrame'] as String?,
      titleFrame: json['titleFrame'] as String?,
      userType: (json['userType'] as num?)?.toInt(),
      tags: json['tags'] == null
          ? null
          : Tags.fromJson(json['tags'] as Map<String, dynamic>),
      fansNum: (json['fansNum'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$RoomListElementImplToJson(
        _$RoomListElementImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'danaId': instance.danaId,
      'username': instance.username,
      'nickname': instance.nickname,
      'email': instance.email,
      'avatar': instance.avatar,
      'sex': instance.sex,
      'birthday': instance.birthday,
      'status': instance.status,
      'origin': instance.origin,
      'desc': instance.desc,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'rid': instance.rid,
      'uid': instance.uid,
      'title': instance.title,
      'coinall': instance.coinall,
      'coinrank': instance.coinrank,
      'level': instance.level,
      'beautyUid': instance.beautyUid,
      'score': instance.score,
      'nobleLevel': instance.nobleLevel,
      'headImgNormal': instance.headImgNormal,
      'headImg': instance.headImg,
      'coin': instance.coin,
      'diamond': instance.diamond,
      'nextLevelNum': instance.nextLevelNum,
      'avatarFrameDressConfigId': instance.avatarFrameDressConfigId,
      'bubbleDressConfigId': instance.bubbleDressConfigId,
      'thisLevelNum': instance.thisLevelNum,
      'rankLevel': instance.rankLevel,
      'avatarFrame': instance.avatarFrame,
      'titleFrame': instance.titleFrame,
      'userType': instance.userType,
      'tags': instance.tags,
      'fansNum': instance.fansNum,
    };

_$TagsImpl _$$TagsImplFromJson(Map<String, dynamic> json) => _$TagsImpl(
      name: json['name'] as String?,
      color: json['color'] as String?,
      nameIcon: json['nameIcon'] as String?,
    );

Map<String, dynamic> _$$TagsImplToJson(_$TagsImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'color': instance.color,
      'nameIcon': instance.nameIcon,
    };
