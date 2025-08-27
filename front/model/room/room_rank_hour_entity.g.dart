// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_rank_hour_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomRankHourEntityImpl _$$RoomRankHourEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomRankHourEntityImpl(
      rankLists: (json['rankLists'] as List<dynamic>?)
          ?.map((e) => PrevHourTopRoom.fromJson(e as Map<String, dynamic>))
          .toList(),
      prevHourTopRoom: (json['prevHourTopRoom'] as List<dynamic>?)
          ?.map((e) => PrevHourTopRoom.fromJson(e as Map<String, dynamic>))
          .toList(),
      userInfo: json['userInfo'] == null
          ? null
          : PrevHourTopRoom.fromJson(json['userInfo'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$RoomRankHourEntityImplToJson(
        _$RoomRankHourEntityImpl instance) =>
    <String, dynamic>{
      'rankLists': instance.rankLists,
      'prevHourTopRoom': instance.prevHourTopRoom,
      'userInfo': instance.userInfo,
    };

_$PrevHourTopRoomImpl _$$PrevHourTopRoomImplFromJson(
        Map<String, dynamic> json) =>
    _$PrevHourTopRoomImpl(
      uid: json['uid'] as String?,
      score: json['score'] as String?,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      diff: json['diff'] as String?,
      rank: json['rank'] as String?,
      userLists: (json['userLists'] as List<dynamic>?)
          ?.map((e) =>
              PrevHourTopRoomUserList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$PrevHourTopRoomImplToJson(
        _$PrevHourTopRoomImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'score': instance.score,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'diff': instance.diff,
      'rank': instance.rank,
      'userLists': instance.userLists,
    };

_$PrevHourTopRoomUserListImpl _$$PrevHourTopRoomUserListImplFromJson(
        Map<String, dynamic> json) =>
    _$PrevHourTopRoomUserListImpl(
      uid: json['uid'] as String?,
      score: json['score'] as String?,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      diff: json['diff'] as String?,
      rank: json['rank'] as String?,
    );

Map<String, dynamic> _$$PrevHourTopRoomUserListImplToJson(
        _$PrevHourTopRoomUserListImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'score': instance.score,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'diff': instance.diff,
      'rank': instance.rank,
    };

_$UserInfoImpl _$$UserInfoImplFromJson(Map<String, dynamic> json) =>
    _$UserInfoImpl(
      uid: json['uid'] as String?,
      score: json['score'] as String?,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      diff: json['diff'] as String?,
      rank: json['rank'] as String?,
      userLists: (json['userLists'] as List<dynamic>?)
          ?.map((e) => UserInfoUserList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$UserInfoImplToJson(_$UserInfoImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'score': instance.score,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'diff': instance.diff,
      'rank': instance.rank,
      'userLists': instance.userLists,
    };

_$UserInfoUserListImpl _$$UserInfoUserListImplFromJson(
        Map<String, dynamic> json) =>
    _$UserInfoUserListImpl(
      uid: json['uid'] as String?,
      score: json['score'] as String?,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      diff: json['diff'] as String?,
      rank: json['rank'] as String?,
    );

Map<String, dynamic> _$$UserInfoUserListImplToJson(
        _$UserInfoUserListImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'score': instance.score,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'diff': instance.diff,
      'rank': instance.rank,
    };
