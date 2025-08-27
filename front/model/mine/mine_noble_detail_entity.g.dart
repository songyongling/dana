// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mine_noble_detail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MineNobleDetailEntityImpl _$$MineNobleDetailEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$MineNobleDetailEntityImpl(
      nobleValue: json['noble_value'] as String?,
      startTime: json['start_time'] as String?,
      endTime: json['end_time'] as String?,
      nobelLevel: json['nobel_level'] as String?,
      leftDays: json['diff_day'] as String?,
      nobleLevelMapping: (json['nobel_level_mapping'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      nobleValueConfig: (json['noble_value_config'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$MineNobleDetailEntityImplToJson(
        _$MineNobleDetailEntityImpl instance) =>
    <String, dynamic>{
      'noble_value': instance.nobleValue,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
      'nobel_level': instance.nobelLevel,
      'diff_day': instance.leftDays,
      'nobel_level_mapping': instance.nobleLevelMapping,
      'noble_value_config': instance.nobleValueConfig,
    };
