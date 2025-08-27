// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rank_relation_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RankRelationListEntityImpl _$$RankRelationListEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RankRelationListEntityImpl(
      list: json['list'] == null
          ? null
          : ListClass.fromJson(json['list'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$RankRelationListEntityImplToJson(
        _$RankRelationListEntityImpl instance) =>
    <String, dynamic>{
      'list': instance.list,
    };

_$ListClassImpl _$$ListClassImplFromJson(Map<String, dynamic> json) =>
    _$ListClassImpl(
      xd: json['1'] == null
          ? null
          : RankRelationLisEntity.fromJson(json['1'] as Map<String, dynamic>),
      gm: json['2'] == null
          ? null
          : RankRelationLisEntity.fromJson(json['2'] as Map<String, dynamic>),
      cp: json['3'] == null
          ? null
          : RankRelationLisEntity.fromJson(json['3'] as Map<String, dynamic>),
      sd: json['4'] == null
          ? null
          : RankRelationLisEntity.fromJson(json['4'] as Map<String, dynamic>),
      st: json['5'] == null
          ? null
          : RankRelationLisEntity.fromJson(json['5'] as Map<String, dynamic>),
      zy: json['6'] == null
          ? null
          : RankRelationLisEntity.fromJson(json['6'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ListClassImplToJson(_$ListClassImpl instance) =>
    <String, dynamic>{
      '1': instance.xd,
      '2': instance.gm,
      '3': instance.cp,
      '4': instance.sd,
      '5': instance.st,
      '6': instance.zy,
    };

_$RankRelationLisEntityImpl _$$RankRelationLisEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RankRelationLisEntityImpl(
      rankLists: (json['rankLists'] as List<dynamic>?)
          ?.map((e) => RankList.fromJson(e as Map<String, dynamic>))
          .toList(),
      userInfo: json['userInfo'] == null
          ? null
          : UserInfo.fromJson(json['userInfo'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$RankRelationLisEntityImplToJson(
        _$RankRelationLisEntityImpl instance) =>
    <String, dynamic>{
      'rankLists': instance.rankLists,
      'userInfo': instance.userInfo,
    };

_$UserInfoImpl _$$UserInfoImplFromJson(Map<String, dynamic> json) =>
    _$UserInfoImpl(
      score: json['score'] as String?,
      uid: json['uid'] as String?,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      oppositeUid: json['opposite_uid'] as String?,
      oppositeNickname: json['opposite_nickname'] as String?,
      oppositeAvatar: json['opposite_avatar'] as String?,
      diff: json['diff'] as String?,
      rank: json['rank'] as String?,
    );

Map<String, dynamic> _$$UserInfoImplToJson(_$UserInfoImpl instance) =>
    <String, dynamic>{
      'score': instance.score,
      'uid': instance.uid,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'opposite_uid': instance.oppositeUid,
      'opposite_nickname': instance.oppositeNickname,
      'opposite_avatar': instance.oppositeAvatar,
      'diff': instance.diff,
      'rank': instance.rank,
    };

_$RankListImpl _$$RankListImplFromJson(Map<String, dynamic> json) =>
    _$RankListImpl(
      score: json['score'] as String?,
      uid: json['uid'] as String?,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      diff: json['diff'] as String?,
      rank: json['rank'] as String?,
      oppositeUid: json['opposite_uid'] as String?,
      oppositeNickname: json['opposite_nickname'] as String?,
      oppositeAvatar: json['opposite_avatar'] as String?,
    );

Map<String, dynamic> _$$RankListImplToJson(_$RankListImpl instance) =>
    <String, dynamic>{
      'score': instance.score,
      'uid': instance.uid,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'diff': instance.diff,
      'rank': instance.rank,
      'opposite_uid': instance.oppositeUid,
      'opposite_nickname': instance.oppositeNickname,
      'opposite_avatar': instance.oppositeAvatar,
    };
