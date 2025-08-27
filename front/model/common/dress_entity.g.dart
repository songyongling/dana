// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dress_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DressEntityImpl _$$DressEntityImplFromJson(Map<String, dynamic> json) =>
    _$DressEntityImpl(
      ver: json['ver'] as String?,
      dress: json['dress'] == null
          ? null
          : Dress.fromJson(json['dress'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$DressEntityImplToJson(_$DressEntityImpl instance) =>
    <String, dynamic>{
      'ver': instance.ver,
      'dress': instance.dress,
    };

_$DressImpl _$$DressImplFromJson(Map<String, dynamic> json) => _$DressImpl(
      dress1: (json['cars'] as List<dynamic>?)
          ?.map((e) => DressType.fromJson(e as Map<String, dynamic>))
          .toList(),
      dress2: (json['avatars'] as List<dynamic>?)
          ?.map((e) => DressType.fromJson(e as Map<String, dynamic>))
          .toList(),
      dress3: (json['chatBubbles'] as List<dynamic>?)
          ?.map((e) => DressType.fromJson(e as Map<String, dynamic>))
          .toList(),
      dress4: (json['effects'] as List<dynamic>?)
          ?.map((e) => DressType.fromJson(e as Map<String, dynamic>))
          .toList(),
      dress5: (json['waves'] as List<dynamic>?)
          ?.map((e) => DressType.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$DressImplToJson(_$DressImpl instance) =>
    <String, dynamic>{
      'cars': instance.dress1,
      'avatars': instance.dress2,
      'chatBubbles': instance.dress3,
      'effects': instance.dress4,
      'waves': instance.dress5,
    };

_$DressTypeImpl _$$DressTypeImplFromJson(Map<String, dynamic> json) =>
    _$DressTypeImpl(
      id: json['id'] as String?,
      fusion: json['fusion'] as String?,
      url: json['url'] as String?,
      mp4: json['mp4'] as String?,
      pointNineUrl: json['pointNineUrl'] as String?,
      rtype: json['rtype'] as String?,
    );

Map<String, dynamic> _$$DressTypeImplToJson(_$DressTypeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fusion': instance.fusion,
      'url': instance.url,
      'mp4': instance.mp4,
      'pointNineUrl': instance.pointNineUrl,
      'rtype': instance.rtype,
    };
