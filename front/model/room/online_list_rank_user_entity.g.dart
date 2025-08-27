// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'online_list_rank_user_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OnlineListRankUserEntityImpl _$$OnlineListRankUserEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$OnlineListRankUserEntityImpl(
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => ListElement.fromJson(e as Map<String, dynamic>))
          .toList(),
      userRank: json['userRank'] == null
          ? null
          : UserRank.fromJson(json['userRank'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$OnlineListRankUserEntityImplToJson(
        _$OnlineListRankUserEntityImpl instance) =>
    <String, dynamic>{
      'list': instance.list,
      'userRank': instance.userRank,
    };

_$ListElementImpl _$$ListElementImplFromJson(Map<String, dynamic> json) =>
    _$ListElementImpl(
      rid: json['rid'] as String?,
      uid: json['uid'] as String?,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      sex: json['sex'],
      coinrank: json['coinrank'] as String?,
      score: (json['score'] as num?)?.toInt(),
      rank: json['rank'] as String?,
      nobleLevel: (json['nobleLevel'] as num?)?.toInt(),
      wealthLevel: (json['wealthLevel'] as num?)?.toInt(),
      charmLevel: (json['charmLevel'] as num?)?.toInt(),
      country: json['country'] as String?,
      countryCode: json['countryCode'] as String?,
      role: json['role'] as String?,
      danaId: json['danaId'] as String?,
      medals:
          (json['medals'] as List<dynamic>?)?.map(MedalModel.fromJson).toList(),
    );

Map<String, dynamic> _$$ListElementImplToJson(_$ListElementImpl instance) =>
    <String, dynamic>{
      'rid': instance.rid,
      'uid': instance.uid,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'sex': instance.sex,
      'coinrank': instance.coinrank,
      'score': instance.score,
      'rank': instance.rank,
      'nobleLevel': instance.nobleLevel,
      'wealthLevel': instance.wealthLevel,
      'charmLevel': instance.charmLevel,
      'country': instance.country,
      'countryCode': instance.countryCode,
      'role': instance.role,
      'danaId': instance.danaId,
      'medals': instance.medals,
    };

_$UserRankImpl _$$UserRankImplFromJson(Map<String, dynamic> json) =>
    _$UserRankImpl(
      rid: json['rid'] as String?,
      uid: json['uid'] as String?,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      sex: json['sex'],
      coinrank: json['coinrank'] as String?,
      score: (json['score'] as num?)?.toInt(),
      rank: json['rank'] as String?,
      diff: json['diff'] as String?,
      nobleLevel: (json['nobleLevel'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$UserRankImplToJson(_$UserRankImpl instance) =>
    <String, dynamic>{
      'rid': instance.rid,
      'uid': instance.uid,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'sex': instance.sex,
      'coinrank': instance.coinrank,
      'score': instance.score,
      'rank': instance.rank,
      'diff': instance.diff,
      'nobleLevel': instance.nobleLevel,
    };
