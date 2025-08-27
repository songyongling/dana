// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gift_exhibition_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GiftExhibitionListEntityImpl _$$GiftExhibitionListEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$GiftExhibitionListEntityImpl(
      list: json['list'] == null
          ? null
          : ListClass.fromJson(json['list'] as Map<String, dynamic>),
      completeNum: json['completeNum'] as String?,
      totalNum: json['totalNum'] as String?,
      isOthers: json['isOthers'] as String?,
      explain: json['explain'] as String?,
      script: json['script'] as String?,
      isReceive: json['isReceive'] as String?,
    );

Map<String, dynamic> _$$GiftExhibitionListEntityImplToJson(
        _$GiftExhibitionListEntityImpl instance) =>
    <String, dynamic>{
      'list': instance.list,
      'completeNum': instance.completeNum,
      'totalNum': instance.totalNum,
      'isOthers': instance.isOthers,
      'explain': instance.explain,
      'script': instance.script,
      'isReceive': instance.isReceive,
    };

_$ListClassImpl _$$ListClassImplFromJson(Map<String, dynamic> json) =>
    _$ListClassImpl(
      special: (json['special'] as List<dynamic>?)
          ?.map((e) => Nomal.fromJson(e as Map<String, dynamic>))
          .toList(),
      nomal: (json['nomal'] as List<dynamic>?)
          ?.map((e) => Nomal.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ListClassImplToJson(_$ListClassImpl instance) =>
    <String, dynamic>{
      'special': instance.special,
      'nomal': instance.nomal,
    };

_$NomalImpl _$$NomalImplFromJson(Map<String, dynamic> json) => _$NomalImpl(
      propId: json['propId'] as String?,
      propNum: json['propNum'] as String?,
      achieveNum: json['achieveNum'] as String?,
      propName: json['propName'] as String?,
      propPic: json['propPic'] as String?,
      propPrice: json['propPrice'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$$NomalImplToJson(_$NomalImpl instance) =>
    <String, dynamic>{
      'propId': instance.propId,
      'propNum': instance.propNum,
      'achieveNum': instance.achieveNum,
      'propName': instance.propName,
      'propPic': instance.propPic,
      'propPrice': instance.propPrice,
      'status': instance.status,
    };
