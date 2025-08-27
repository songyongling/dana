// To parse this JSON data, do
//
//     final roomRedPacketLuckyEntity = roomRedPacketLuckyEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_red_packet_lucky_entity.freezed.dart';
part 'room_red_packet_lucky_entity.g.dart';

List<RoomRedPacketLuckyEntity> roomRedPacketLuckyEntityFromJson(String str) => List<RoomRedPacketLuckyEntity>.from(json.decode(str).map((x) => RoomRedPacketLuckyEntity.fromJson(x)));

String roomRedPacketLuckyEntityToJson(List<RoomRedPacketLuckyEntity> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

@freezed
class RoomRedPacketLuckyEntity with _$RoomRedPacketLuckyEntity {
  const factory RoomRedPacketLuckyEntity({
    String? id,
    String? rid,
    @JsonKey(name: 'red_id') String? redId,
    String? uid,
    String? num,
    @JsonKey(name: 'money_coin') String? moneyCoin,
    @JsonKey(name: 'created_at') String? createdAt,
    String? nickname,
    @JsonKey(name: 'head_img') String? headImg,
  }) = _RoomRedPacketLuckyEntity;

  factory RoomRedPacketLuckyEntity.fromJson(Map<String, dynamic> json) => _$RoomRedPacketLuckyEntityFromJson(json);
}
