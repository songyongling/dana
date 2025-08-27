// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rank_top3_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserInfoOfRankImpl _$$UserInfoOfRankImplFromJson(Map<String, dynamic> json) =>
    _$UserInfoOfRankImpl(
      userId: json['userId'] as String?,
      danaId: json['danaId'] as String?,
      nickName: json['nickName'] as String?,
      avatar: json['avatar'] as String?,
      sex: (json['sex'] as num?)?.toInt(),
      country: json['country'] as String?,
      rankVal: (json['rankVal'] as num?)?.toInt(),
      rankIndex: (json['rankIndex'] as num?)?.toInt(),
      wealthLv: (json['wealthLv'] as num?)?.toInt(),
      charmLv: (json['charmLv'] as num?)?.toInt(),
      nobleLevel: (json['nobleLevel'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$UserInfoOfRankImplToJson(
        _$UserInfoOfRankImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'danaId': instance.danaId,
      'nickName': instance.nickName,
      'avatar': instance.avatar,
      'sex': instance.sex,
      'country': instance.country,
      'rankVal': instance.rankVal,
      'rankIndex': instance.rankIndex,
      'wealthLv': instance.wealthLv,
      'charmLv': instance.charmLv,
      'nobleLevel': instance.nobleLevel,
    };
