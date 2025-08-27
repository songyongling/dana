// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gift_wall_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GiftWallListEntityImpl _$$GiftWallListEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$GiftWallListEntityImpl(
      lightList: (json['light_list'] as List<dynamic>?)
          ?.map((e) => LightListElement.fromJson(e as Map<String, dynamic>))
          .toList(),
      notIlluminatedList: (json['not_illuminated_list'] as List<dynamic>?)
          ?.map((e) => LightListElement.fromJson(e as Map<String, dynamic>))
          .toList(),
      lightListCount: json['light_list_count'] as String?,
      notLightListCount: json['not_illuminated_list_count'] as String?,
    );

Map<String, dynamic> _$$GiftWallListEntityImplToJson(
        _$GiftWallListEntityImpl instance) =>
    <String, dynamic>{
      'light_list': instance.lightList,
      'not_illuminated_list': instance.notIlluminatedList,
      'light_list_count': instance.lightListCount,
      'not_illuminated_list_count': instance.notLightListCount,
    };

_$LightListElementImpl _$$LightListElementImplFromJson(
        Map<String, dynamic> json) =>
    _$LightListElementImpl(
      giftId: json['gift_id'] as String?,
      title: json['title'] as String?,
      price: json['price'] as String?,
      spic: json['spic'] as String?,
      num: json['num'] as String?,
    );

Map<String, dynamic> _$$LightListElementImplToJson(
        _$LightListElementImpl instance) =>
    <String, dynamic>{
      'gift_id': instance.giftId,
      'title': instance.title,
      'price': instance.price,
      'spic': instance.spic,
      'num': instance.num,
    };
