// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tab_room_labal_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TabRoomLabalEntityImpl _$$TabRoomLabalEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$TabRoomLabalEntityImpl(
      list: (json['list'] as List<dynamic>?)
          ?.map(
              (e) => TabRoomLabalListEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TabRoomLabalEntityImplToJson(
        _$TabRoomLabalEntityImpl instance) =>
    <String, dynamic>{
      'list': instance.list,
    };

_$TabRoomLabalListEntityImpl _$$TabRoomLabalListEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$TabRoomLabalListEntityImpl(
      id: json['id'] as String?,
      name: json['name'] as String?,
      pic: json['pic'] as String?,
    );

Map<String, dynamic> _$$TabRoomLabalListEntityImplToJson(
        _$TabRoomLabalListEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'pic': instance.pic,
    };
