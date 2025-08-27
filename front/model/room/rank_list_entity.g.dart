// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rank_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RankListEntityImpl _$$RankListEntityImplFromJson(Map<String, dynamic> json) =>
    _$RankListEntityImpl(
      list: json['list'] == null
          ? null
          : ListClass.fromJson(json['list'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$RankListEntityImplToJson(
        _$RankListEntityImpl instance) =>
    <String, dynamic>{
      'list': instance.list,
    };

_$ListClassImpl _$$ListClassImplFromJson(Map<String, dynamic> json) =>
    _$ListClassImpl(
      day: (json['day'] as List<dynamic>?)
          ?.map((e) => Day.fromJson(e as Map<String, dynamic>))
          .toList(),
      week: (json['week'] as List<dynamic>?)
          ?.map((e) => Day.fromJson(e as Map<String, dynamic>))
          .toList(),
      month: (json['month'] as List<dynamic>?)
          ?.map((e) => Day.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ListClassImplToJson(_$ListClassImpl instance) =>
    <String, dynamic>{
      'day': instance.day,
      'week': instance.week,
      'month': instance.month,
    };

_$DayImpl _$$DayImplFromJson(Map<String, dynamic> json) => _$DayImpl(
      uid: json['uid'] as String?,
      avatar: json['avatar'] as String?,
      nickname: json['nickname'] as String?,
      sex: json['sex'] as String?,
      rank: json['rank'] as String?,
      coinrank: json['coinrank'] as String?,
      gap: json['gap'] as String?,
      nobleLevel: json['noble_level'] as String?,
    );

Map<String, dynamic> _$$DayImplToJson(_$DayImpl instance) => <String, dynamic>{
      'uid': instance.uid,
      'avatar': instance.avatar,
      'nickname': instance.nickname,
      'sex': instance.sex,
      'rank': instance.rank,
      'coinrank': instance.coinrank,
      'gap': instance.gap,
      'noble_level': instance.nobleLevel,
    };
