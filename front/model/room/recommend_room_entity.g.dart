// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recommend_room_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RecommendRoomEntityImpl _$$RecommendRoomEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RecommendRoomEntityImpl(
      roomList: (json['roomList'] as List<dynamic>?)
          ?.map((e) => RoomList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RecommendRoomEntityImplToJson(
        _$RecommendRoomEntityImpl instance) =>
    <String, dynamic>{
      'roomList': instance.roomList,
    };

_$RoomListImpl _$$RoomListImplFromJson(Map<String, dynamic> json) =>
    _$RoomListImpl(
      rid: json['rid'] as String?,
      uid: json['uid'] as String?,
      poster: json['poster'] as String?,
      avatar: json['avatar'] as String?,
      title: json['title'] as String?,
      desc: json['desc'] as String?,
      heatNum: json['heatNum'] as String?,
      labelId: json['labelId'] as String?,
      labelName: json['labelName'] as String?,
      labelNameIcon: json['labelNameIcon'] as String?,
      labelColor: json['labelColor'] as String?,
      voiceList: json['voiceList'] as List<dynamic>?,
      topTm: json['topTm'] as String?,
    );

Map<String, dynamic> _$$RoomListImplToJson(_$RoomListImpl instance) =>
    <String, dynamic>{
      'rid': instance.rid,
      'uid': instance.uid,
      'poster': instance.poster,
      'avatar': instance.avatar,
      'title': instance.title,
      'desc': instance.desc,
      'heatNum': instance.heatNum,
      'labelId': instance.labelId,
      'labelName': instance.labelName,
      'labelNameIcon': instance.labelNameIcon,
      'labelColor': instance.labelColor,
      'voiceList': instance.voiceList,
      'topTm': instance.topTm,
    };
