// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_setting_background_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomSettingBackgroundEntityImpl _$$RoomSettingBackgroundEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomSettingBackgroundEntityImpl(
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => ListElement.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RoomSettingBackgroundEntityImplToJson(
        _$RoomSettingBackgroundEntityImpl instance) =>
    <String, dynamic>{
      'list': instance.list,
    };

_$ListElementImpl _$$ListElementImplFromJson(Map<String, dynamic> json) =>
    _$ListElementImpl(
      background: json['background'] as String?,
      use: json['use'] as String?,
    );

Map<String, dynamic> _$$ListElementImplToJson(_$ListElementImpl instance) =>
    <String, dynamic>{
      'background': instance.background,
      'use': instance.use,
    };
