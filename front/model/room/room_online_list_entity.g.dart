// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_online_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomOnlineListEntityImpl _$$RoomOnlineListEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomOnlineListEntityImpl(
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => ListElement.fromJson(e as Map<String, dynamic>))
          .toList(),
      score: json['score'] as String?,
      num: (json['num'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$RoomOnlineListEntityImplToJson(
        _$RoomOnlineListEntityImpl instance) =>
    <String, dynamic>{
      'list': instance.list,
      'score': instance.score,
      'num': instance.num,
    };
