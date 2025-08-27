// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_noble_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomNobleEntityImpl _$$RoomNobleEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomNobleEntityImpl(
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => UserRank.fromJson(e as Map<String, dynamic>))
          .toList(),
      userRank: json['userRank'] == null
          ? null
          : UserRank.fromJson(json['userRank'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$RoomNobleEntityImplToJson(
        _$RoomNobleEntityImpl instance) =>
    <String, dynamic>{
      'list': instance.list,
      'userRank': instance.userRank,
    };

_$UserRankImpl _$$UserRankImplFromJson(Map<String, dynamic> json) =>
    _$UserRankImpl(
      uid: json['uid'] as String?,
      score: json['score'] as String?,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      diff: json['diff'] as String?,
      diffNext: json['diff_next'] as String?,
      diffNextLevel: json['diff_next_level'] as String?,
      coinrank: json['coinrank'] as String?,
      rank: json['rank'] as String?,
      nobleLevel: json['noble_level'] as String?,
      sex: json['sex'] as String?,
    );

Map<String, dynamic> _$$UserRankImplToJson(_$UserRankImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'score': instance.score,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'diff': instance.diff,
      'diff_next': instance.diffNext,
      'diff_next_level': instance.diffNextLevel,
      'coinrank': instance.coinrank,
      'rank': instance.rank,
      'noble_level': instance.nobleLevel,
      'sex': instance.sex,
    };
