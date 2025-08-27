// To parse this JSON data, do
//
//     final roomPkEntity = roomPkEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'room_pk_entity.freezed.dart';
part 'room_pk_entity.g.dart';

RoomPkEntity roomPkEntityFromJson(String str) => RoomPkEntity.fromJson(json.decode(str));

String roomPkEntityToJson(RoomPkEntity data) => json.encode(data.toJson());

@freezed
class RoomPkEntity with _$RoomPkEntity {
  const factory RoomPkEntity({
    String? rid,
    String? type,
    String? status,
    String? desc,
    String? endTime,
    String? win,
    String? leftIntegral,
    String? rightIntegral,
    List<Integral>? integral,
  }) = _RoomPkEntity;

  factory RoomPkEntity.fromJson(Map<String, dynamic> json) => _$RoomPkEntityFromJson(json);
}

@freezed
class Integral with _$Integral {
  const factory Integral({
    String? seat,
    String? integral,
  }) = _Integral;

  factory Integral.fromJson(Map<String, dynamic> json) => _$IntegralFromJson(json);
}
