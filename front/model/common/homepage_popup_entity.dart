// To parse this JSON data, do
//
//     final homepagePopupEntity = homepagePopupEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'homepage_popup_entity.freezed.dart';
part 'homepage_popup_entity.g.dart';

HomepagePopupEntity homepagePopupEntityFromJson(String str) => HomepagePopupEntity.fromJson(json.decode(str));

String homepagePopupEntityToJson(HomepagePopupEntity data) => json.encode(data.toJson());

@freezed
class HomepagePopupEntity with _$HomepagePopupEntity {
  const factory HomepagePopupEntity({
    String? id,
    String? type,
    String? showCount,
    String? banner,
    String? url,
  }) = _HomepagePopupEntity;

  factory HomepagePopupEntity.fromJson(Map<String, dynamic> json) => _$HomepagePopupEntityFromJson(json);
}
