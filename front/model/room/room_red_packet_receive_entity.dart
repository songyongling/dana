// To parse this JSON data, do
//
//     final roomRedPacketReceiveEntity = roomRedPacketReceiveEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_red_packet_receive_entity.freezed.dart';
part 'room_red_packet_receive_entity.g.dart';

RoomRedPacketReceiveEntity roomRedPacketReceiveEntityFromJson(String str) => RoomRedPacketReceiveEntity.fromJson(json.decode(str));

String roomRedPacketReceiveEntityToJson(RoomRedPacketReceiveEntity data) => json.encode(data.toJson());

@freezed
class RoomRedPacketReceiveEntity with _$RoomRedPacketReceiveEntity {
  const factory RoomRedPacketReceiveEntity({
    String? rid,
    @JsonKey(name: 'red_id') String? redId,
    String? uid,
    String? num,
    @JsonKey(name: 'money_coin') String? moneyCoin,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at')  String? updatedAt,
    @JsonKey(name: 'is_receive') String? isReceive,
  }) = _RoomRedPacketReceiveEntity;

  factory RoomRedPacketReceiveEntity.fromJson(Map<String, dynamic> json) => _$RoomRedPacketReceiveEntityFromJson(json);
}
