// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mine_noble_config_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MineNobleConfigEntityImpl _$$MineNobleConfigEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$MineNobleConfigEntityImpl(
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => ListElement.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$MineNobleConfigEntityImplToJson(
        _$MineNobleConfigEntityImpl instance) =>
    <String, dynamic>{
      'list': instance.list,
    };

_$ListElementImpl _$$ListElementImplFromJson(Map<String, dynamic> json) =>
    _$ListElementImpl(
      first: json['first'] as String?,
      level: json['level'] as String?,
      renew: json['renew'] as String?,
      isFirst: json['is_first'] as String?,
      firstRefundCoin: json['first_refund_coins'] as String?,
      renewRefundCoin: json['renew_refund_coins'] as String?,
      endData: json['end_date'] as String?,
    );

Map<String, dynamic> _$$ListElementImplToJson(_$ListElementImpl instance) =>
    <String, dynamic>{
      'first': instance.first,
      'level': instance.level,
      'renew': instance.renew,
      'is_first': instance.isFirst,
      'first_refund_coins': instance.firstRefundCoin,
      'renew_refund_coins': instance.renewRefundCoin,
      'end_date': instance.endData,
    };
