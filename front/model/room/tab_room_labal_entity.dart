// To parse this JSON data, do
//
//     final tabRoomLabalEntity = tabRoomLabalEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'tab_room_labal_entity.freezed.dart';
part 'tab_room_labal_entity.g.dart';

TabRoomLabalEntity tabRoomLabalEntityFromJson(String str) => TabRoomLabalEntity.fromJson(json.decode(str));

String tabRoomLabalEntityToJson(TabRoomLabalEntity data) => json.encode(data.toJson());

@freezed
class TabRoomLabalEntity with _$TabRoomLabalEntity {
  const factory TabRoomLabalEntity({
    List<TabRoomLabalListEntity>? list,
  }) = _TabRoomLabalEntity;

  factory TabRoomLabalEntity.fromJson(Map<String, dynamic> json) => _$TabRoomLabalEntityFromJson(json);
}

@freezed
class TabRoomLabalListEntity with _$TabRoomLabalListEntity {
  const factory TabRoomLabalListEntity({
    String? id,
    String? name,
    String? pic,
  }) = _TabRoomLabalListEntity;

  factory TabRoomLabalListEntity.fromJson(Map<String, dynamic> json) => _$TabRoomLabalListEntityFromJson(json);
}
