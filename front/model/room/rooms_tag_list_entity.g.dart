// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rooms_tag_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomsTagListEntityImpl _$$RoomsTagListEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomsTagListEntityImpl(
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => ListTag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RoomsTagListEntityImplToJson(
        _$RoomsTagListEntityImpl instance) =>
    <String, dynamic>{
      'list': instance.list,
    };

_$ListTagImpl _$$ListTagImplFromJson(Map<String, dynamic> json) =>
    _$ListTagImpl(
      id: json['id'] as String?,
      name: json['name'] as String?,
      pic: json['pic'] as String?,
      color: json['color'] as String?,
      picSmall: json['picSmall'] as String?,
    );

Map<String, dynamic> _$$ListTagImplToJson(_$ListTagImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'pic': instance.pic,
      'color': instance.color,
      'picSmall': instance.picSmall,
    };
