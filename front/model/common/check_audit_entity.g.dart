// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_audit_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CheckAuditEntityImpl _$$CheckAuditEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$CheckAuditEntityImpl(
      dev: json['dev'] == null
          ? null
          : Dev.fromJson(json['dev'] as Map<String, dynamic>),
      online: json['online'] == null
          ? null
          : Dev.fromJson(json['online'] as Map<String, dynamic>),
      status: json['status'] as String?,
    );

Map<String, dynamic> _$$CheckAuditEntityImplToJson(
        _$CheckAuditEntityImpl instance) =>
    <String, dynamic>{
      'dev': instance.dev,
      'online': instance.online,
      'status': instance.status,
    };

_$DevImpl _$$DevImplFromJson(Map<String, dynamic> json) => _$DevImpl(
      main: json['main'] as String?,
      passport: json['passport'] as String?,
      pic: json['pic'] as String?,
      h5: json['h5'] as String?,
    );

Map<String, dynamic> _$$DevImplToJson(_$DevImpl instance) => <String, dynamic>{
      'main': instance.main,
      'passport': instance.passport,
      'pic': instance.pic,
      'h5': instance.h5,
    };
