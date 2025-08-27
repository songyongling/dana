// To parse this JSON data, do
//
//     final roomHistoryGiftEntity = roomHistoryGiftEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_history_gift_entity.freezed.dart';
part 'room_history_gift_entity.g.dart';

List<RoomHistoryGiftEntity> roomHistoryGiftEntityFromJson(String str) => List<RoomHistoryGiftEntity>.from(json.decode(str).map((x) => RoomHistoryGiftEntity.fromJson(x)));

String roomHistoryGiftEntityToJson(List<RoomHistoryGiftEntity> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

@freezed
class RoomHistoryGiftEntity with _$RoomHistoryGiftEntity {
  const factory RoomHistoryGiftEntity({
    String? priceSum,
    String? title,
    String? sendId,
    String? sendNickname,
    String? obtainId,
    String? obtainNickname,
    String? num,
    String? img,
  }) = _RoomHistoryGiftEntity;

  factory RoomHistoryGiftEntity.fromJson(Map<String, dynamic> json) => _$RoomHistoryGiftEntityFromJson(json);
}
