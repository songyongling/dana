// To parse this JSON data, do
//
//     final mineNobleConfigEntity = mineNobleConfigEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'mine_noble_config_entity.freezed.dart';

part 'mine_noble_config_entity.g.dart';

MineNobleConfigEntity mineNobleConfigEntityFromJson(String str) =>
    MineNobleConfigEntity.fromJson(json.decode(str));

String mineNobleConfigEntityToJson(MineNobleConfigEntity data) =>
    json.encode(data.toJson());

@freezed
class MineNobleConfigEntity with _$MineNobleConfigEntity {
  const factory MineNobleConfigEntity({
    List<ListElement>? list,
  }) = _MineNobleConfigEntity;

  factory MineNobleConfigEntity.fromJson(Map<String, dynamic> json) =>
      _$MineNobleConfigEntityFromJson(json);
}

@freezed
class ListElement with _$ListElement {
  const factory ListElement({
    String? first,
    String? level,
    String? renew,
    @JsonKey(name: 'is_first') String? isFirst,
    @JsonKey(name: 'first_refund_coins') String? firstRefundCoin,
    @JsonKey(name: 'renew_refund_coins') String? renewRefundCoin,
    @JsonKey(name: 'end_date') String? endData,
  }) = _ListElement;

  factory ListElement.fromJson(Map<String, dynamic> json) =>
      _$ListElementFromJson(json);
}
