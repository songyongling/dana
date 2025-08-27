// To parse this JSON data, do
//
//     final roomRedPacketDetailsEntity = roomRedPacketDetailsEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_red_packet_details_entity.freezed.dart';

part 'room_red_packet_details_entity.g.dart';

RoomRedPacketDetailsEntity roomRedPacketDetailsEntityFromJson(String str) =>
    RoomRedPacketDetailsEntity.fromJson(json.decode(str));

String roomRedPacketDetailsEntityToJson(RoomRedPacketDetailsEntity data) =>
    json.encode(data.toJson());

@freezed
class RoomRedPacketDetailsEntity with _$RoomRedPacketDetailsEntity {
  const factory RoomRedPacketDetailsEntity({
    String? id,
    String? rid,
    String? uid,
    String? num,
    @JsonKey(name: 'money_coin') String? moneyCoin,
    @JsonKey(name: 'receive_at') String? receiveAt,
    @JsonKey(name: 'expire_at') String? expireAt,
    @JsonKey(name: 'created_at') String? createdAt,
    String? status,
    String? nickname,
    @JsonKey(name: 'head_img') String? headImg,
    String? serviceTime,
  }) = _RoomRedPacketDetailsEntity;

  factory RoomRedPacketDetailsEntity.fromJson(Map<String, dynamic> json) =>
      _$RoomRedPacketDetailsEntityFromJson(json);
}
