// To parse this JSON data, do
//
//     final roomRedPacketEntity = roomRedPacketEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_red_packet_entity.freezed.dart';
part 'room_red_packet_entity.g.dart';

RoomRedPacketEntity roomRedPacketEntityFromJson(String str) => RoomRedPacketEntity.fromJson(json.decode(str));

String roomRedPacketEntityToJson(RoomRedPacketEntity data) => json.encode(data.toJson());

@Freezed(makeCollectionsUnmodifiable: false)
class RoomRedPacketEntity with _$RoomRedPacketEntity {
  const factory RoomRedPacketEntity({
    String? serviceTime,
    List<RoomRedPacketListElement>? list,
  }) = _RoomRedPacketEntity;

  factory RoomRedPacketEntity.fromJson(Map<String, dynamic> json) => _$RoomRedPacketEntityFromJson(json);
}

@freezed
class RoomRedPacketListElement with _$RoomRedPacketListElement {
  const factory RoomRedPacketListElement({
    String? id,
    String? rid,
    String? uid,
    String? num,
    String? nickname,
    @JsonKey(name: 'head_img') String? headImg,
    @JsonKey(name: 'money_coin') String? moneyCoin,
    @JsonKey(name: 'receive_at') String? receiveAt,
    @JsonKey(name: 'expire_at') String? expireAt,
    @JsonKey(name: 'created_at') String? createdAt,
    String? status,
  }) = _RoomRedPacketListElement;

  factory RoomRedPacketListElement.fromJson(Map<String, dynamic> json) => _$RoomRedPacketListElementFromJson(json);
}
