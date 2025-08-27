// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_history_gift_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomHistoryGiftEntityImpl _$$RoomHistoryGiftEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomHistoryGiftEntityImpl(
      priceSum: json['priceSum'] as String?,
      title: json['title'] as String?,
      sendId: json['sendId'] as String?,
      sendNickname: json['sendNickname'] as String?,
      obtainId: json['obtainId'] as String?,
      obtainNickname: json['obtainNickname'] as String?,
      num: json['num'] as String?,
      img: json['img'] as String?,
    );

Map<String, dynamic> _$$RoomHistoryGiftEntityImplToJson(
        _$RoomHistoryGiftEntityImpl instance) =>
    <String, dynamic>{
      'priceSum': instance.priceSum,
      'title': instance.title,
      'sendId': instance.sendId,
      'sendNickname': instance.sendNickname,
      'obtainId': instance.obtainId,
      'obtainNickname': instance.obtainNickname,
      'num': instance.num,
      'img': instance.img,
    };
