// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tab_room_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TabRoomListEntityImpl _$$TabRoomListEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$TabRoomListEntityImpl(
      roomList: (json['roomList'] as List<dynamic>?)
          ?.map((e) => RoomList.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: json['total'] as String?,
      totalPage: json['totalPage'] as String?,
    );

Map<String, dynamic> _$$TabRoomListEntityImplToJson(
        _$TabRoomListEntityImpl instance) =>
    <String, dynamic>{
      'roomList': instance.roomList,
      'total': instance.total,
      'totalPage': instance.totalPage,
    };

_$RoomListImpl _$$RoomListImplFromJson(Map<String, dynamic> json) =>
    _$RoomListImpl(
      rid: json['rid'] as String?,
      danaId: json['danaId'] as String?,
      uid: json['uid'] as String?,
      avatar: json['avatar'] as String?,
      title: json['title'] as String?,
      desc: json['desc'] as String?,
      heatNum: json['heatNum'] as String?,
      labelId: json['labelId'] as String?,
      labelName: json['labelName'] as String?,
      poster: json['poster'] as String?,
      country: json['country'] as String?,
      labelColor: json['labelColor'] as String?,
      redEnvelope: json['red_envelope'] as String?,
      labelNameIcon: json['labelNameIcon'] as String?,
      voiceList: (json['voiceList'] as List<dynamic>?)
          ?.map((e) => VoiceList.fromJson(e as Map<String, dynamic>))
          .toList(),
      beautyUid: json['beauty_uid'] as String?,
      boxUrl: json['boxUrl'] as String?,
      boxLv: (json['boxLv'] as num?)?.toInt(),
      boxExpPercent: (json['boxExpPercent'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$RoomListImplToJson(_$RoomListImpl instance) =>
    <String, dynamic>{
      'rid': instance.rid,
      'danaId': instance.danaId,
      'uid': instance.uid,
      'avatar': instance.avatar,
      'title': instance.title,
      'desc': instance.desc,
      'heatNum': instance.heatNum,
      'labelId': instance.labelId,
      'labelName': instance.labelName,
      'poster': instance.poster,
      'country': instance.country,
      'labelColor': instance.labelColor,
      'red_envelope': instance.redEnvelope,
      'labelNameIcon': instance.labelNameIcon,
      'voiceList': instance.voiceList,
      'beauty_uid': instance.beautyUid,
      'boxUrl': instance.boxUrl,
      'boxLv': instance.boxLv,
      'boxExpPercent': instance.boxExpPercent,
    };

_$VoiceListImpl _$$VoiceListImplFromJson(Map<String, dynamic> json) =>
    _$VoiceListImpl(
      uid: json['uid'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$$VoiceListImplToJson(_$VoiceListImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'avatar': instance.avatar,
    };
