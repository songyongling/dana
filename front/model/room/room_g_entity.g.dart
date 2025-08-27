// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_g_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomGEntityImpl _$$RoomGEntityImplFromJson(Map<String, dynamic> json) =>
    _$RoomGEntityImpl(
      gameList: (json['gameList'] as List<dynamic>?)
          ?.map((e) => GameList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RoomGEntityImplToJson(_$RoomGEntityImpl instance) =>
    <String, dynamic>{
      'gameList': instance.gameList,
    };

_$GameListImpl _$$GameListImplFromJson(Map<String, dynamic> json) =>
    _$GameListImpl(
      title: json['title'] as String?,
      img: json['img'] as String?,
      h5: json['h5'] as String?,
    );

Map<String, dynamic> _$$GameListImplToJson(_$GameListImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'img': instance.img,
      'h5': instance.h5,
    };
