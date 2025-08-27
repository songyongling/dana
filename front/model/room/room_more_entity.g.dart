// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_more_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomMoreEntityImpl _$$RoomMoreEntityImplFromJson(Map<String, dynamic> json) =>
    _$RoomMoreEntityImpl(
      labelList: (json['labelList'] as List<dynamic>?)
          ?.map((e) => LabelList.fromJson(e as Map<String, dynamic>))
          .toList(),
      followRoomList: (json['followRoomList'] as List<dynamic>?)
          ?.map((e) => FollowRoomList.fromJson(e as Map<String, dynamic>))
          .toList(),
      recRoomList: (json['recRoomList'] as List<dynamic>?)
          ?.map((e) => RecRoomList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RoomMoreEntityImplToJson(
        _$RoomMoreEntityImpl instance) =>
    <String, dynamic>{
      'labelList': instance.labelList,
      'followRoomList': instance.followRoomList,
      'recRoomList': instance.recRoomList,
    };

_$FollowRoomListImpl _$$FollowRoomListImplFromJson(Map<String, dynamic> json) =>
    _$FollowRoomListImpl(
      rid: json['rid'] as String?,
      uid: json['uid'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$$FollowRoomListImplToJson(
        _$FollowRoomListImpl instance) =>
    <String, dynamic>{
      'rid': instance.rid,
      'uid': instance.uid,
      'avatar': instance.avatar,
    };

_$LabelListImpl _$$LabelListImplFromJson(Map<String, dynamic> json) =>
    _$LabelListImpl(
      id: json['id'] as String?,
      name: json['name'] as String?,
      pic: json['pic'] as String?,
      picSmall: json['picSmall'] as String?,
      color: json['color'] as String?,
    );

Map<String, dynamic> _$$LabelListImplToJson(_$LabelListImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'pic': instance.pic,
      'picSmall': instance.picSmall,
      'color': instance.color,
    };

_$RecRoomListImpl _$$RecRoomListImplFromJson(Map<String, dynamic> json) =>
    _$RecRoomListImpl(
      rid: json['rid'] as String?,
      uid: json['uid'] as String?,
      danaId: json['danaId'] as String?,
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
      beautyUid: json['beautyUid'] as String?,
    );

Map<String, dynamic> _$$RecRoomListImplToJson(_$RecRoomListImpl instance) =>
    <String, dynamic>{
      'rid': instance.rid,
      'uid': instance.uid,
      'danaId': instance.danaId,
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
      'beautyUid': instance.beautyUid,
    };
