// To parse this JSON data, do
//
//     final dressEntity = dressEntityFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'dress_entity.freezed.dart';
part 'dress_entity.g.dart';

DressEntity dressEntityFromJson(String str) => DressEntity.fromJson(json.decode(str));

String dressEntityToJson(DressEntity data) => json.encode(data.toJson());

@freezed
class DressEntity with _$DressEntity {
  const factory DressEntity({
    String? ver,
    Dress? dress,
  }) = _DressEntity;

  factory DressEntity.fromJson(Map<String, dynamic> json) => _$DressEntityFromJson(json);
}

@freezed
class Dress with _$Dress {
  const factory Dress({
    @JsonKey(name: 'cars') List<DressType>? dress1,
    @JsonKey(name: 'avatars') List<DressType>? dress2,
    @JsonKey(name: 'chatBubbles') List<DressType>? dress3,
    @JsonKey(name: 'effects') List<DressType>? dress4,
    @JsonKey(name: 'waves') List<DressType>? dress5,
  }) = _Dress;

  factory Dress.fromJson(Map<String, dynamic> json) => _$DressFromJson(json);
}

@freezed
class DressType with _$DressType {
  const factory DressType({
    String? id,
    String? fusion,
    String? url,
    String? mp4,
    String? pointNineUrl,
    String? rtype,
  }) = _DressType;

  factory DressType.fromJson(Map<String, dynamic> json) => _$DressTypeFromJson(json);
}
