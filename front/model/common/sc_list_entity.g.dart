// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sc_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ScListEntityImpl _$$ScListEntityImplFromJson(Map<String, dynamic> json) =>
    _$ScListEntityImpl(
      status: json['status'] as String?,
      config: (json['config'] as List<dynamic>?)
          ?.map((e) => Config.fromJson(e as Map<String, dynamic>))
          .toList(),
      rule: json['rule'] as String?,
      money: json['money'] as String?,
    );

Map<String, dynamic> _$$ScListEntityImplToJson(_$ScListEntityImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'config': instance.config,
      'rule': instance.rule,
      'money': instance.money,
    };

_$ConfigImpl _$$ConfigImplFromJson(Map<String, dynamic> json) => _$ConfigImpl(
      money: json['money'] as String?,
      award: (json['award'] as List<dynamic>?)
          ?.map((e) => Award.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ConfigImplToJson(_$ConfigImpl instance) =>
    <String, dynamic>{
      'money': instance.money,
      'award': instance.award,
    };

_$AwardImpl _$$AwardImplFromJson(Map<String, dynamic> json) => _$AwardImpl(
      id: json['id'] as String?,
      func: json['func'] as String?,
      expire: json['expire'] as String?,
      name: json['name'] as String?,
      pic: json['pic'] as String?,
    );

Map<String, dynamic> _$$AwardImplToJson(_$AwardImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'func': instance.func,
      'expire': instance.expire,
      'name': instance.name,
      'pic': instance.pic,
    };
