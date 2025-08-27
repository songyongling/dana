// To parse this JSON data, do
//
//     final roomRedPacketHistoryEntity = roomRedPacketHistoryEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_red_packet_history_entity.freezed.dart';
part 'room_red_packet_history_entity.g.dart';

RoomRedPacketHistoryEntity roomRedPacketHistoryEntityFromJson(String str) => RoomRedPacketHistoryEntity.fromJson(json.decode(str));

String roomRedPacketHistoryEntityToJson(RoomRedPacketHistoryEntity data) => json.encode(data.toJson());

@freezed
class RoomRedPacketHistoryEntity with _$RoomRedPacketHistoryEntity {
  const factory RoomRedPacketHistoryEntity({
    String? count,
    List<ListElement>? list,
  }) = _RoomRedPacketHistoryEntity;

  factory RoomRedPacketHistoryEntity.fromJson(Map<String, dynamic> json) => _$RoomRedPacketHistoryEntityFromJson(json);
}

@freezed
class ListElement with _$ListElement {
  const factory ListElement({
    String? id,
    String? rid,
    String? uid,
    String? num,
    @JsonKey(name: 'money_coin') String? moneyCoin,
    @JsonKey(name: 'receive_at') String? receiveAt,
    @JsonKey(name: 'expire_at') String? expireAt,
    @JsonKey(name: 'created_at') String? createdAt,
    String? status,
  }) = _ListElement;

  factory ListElement.fromJson(Map<String, dynamic> json) => _$ListElementFromJson(json);
}
