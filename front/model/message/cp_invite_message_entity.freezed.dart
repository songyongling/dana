// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cp_invite_message_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CpInviteMessageEntity _$CpInviteMessageEntityFromJson(
    Map<String, dynamic> json) {
  return _CpInviteMessageEntity.fromJson(json);
}

/// @nodoc
mixin _$CpInviteMessageEntity {
  String? get id => throw _privateConstructorUsedError;
  String? get desc => throw _privateConstructorUsedError;
  String? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'type_format')
  String? get typeFormat => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CpInviteMessageEntityCopyWith<CpInviteMessageEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CpInviteMessageEntityCopyWith<$Res> {
  factory $CpInviteMessageEntityCopyWith(CpInviteMessageEntity value,
          $Res Function(CpInviteMessageEntity) then) =
      _$CpInviteMessageEntityCopyWithImpl<$Res, CpInviteMessageEntity>;
  @useResult
  $Res call(
      {String? id,
      String? desc,
      String? type,
      @JsonKey(name: 'type_format') String? typeFormat});
}

/// @nodoc
class _$CpInviteMessageEntityCopyWithImpl<$Res,
        $Val extends CpInviteMessageEntity>
    implements $CpInviteMessageEntityCopyWith<$Res> {
  _$CpInviteMessageEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? desc = freezed,
    Object? type = freezed,
    Object? typeFormat = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      typeFormat: freezed == typeFormat
          ? _value.typeFormat
          : typeFormat // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CpInviteMessageEntityImplCopyWith<$Res>
    implements $CpInviteMessageEntityCopyWith<$Res> {
  factory _$$CpInviteMessageEntityImplCopyWith(
          _$CpInviteMessageEntityImpl value,
          $Res Function(_$CpInviteMessageEntityImpl) then) =
      __$$CpInviteMessageEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? desc,
      String? type,
      @JsonKey(name: 'type_format') String? typeFormat});
}

/// @nodoc
class __$$CpInviteMessageEntityImplCopyWithImpl<$Res>
    extends _$CpInviteMessageEntityCopyWithImpl<$Res,
        _$CpInviteMessageEntityImpl>
    implements _$$CpInviteMessageEntityImplCopyWith<$Res> {
  __$$CpInviteMessageEntityImplCopyWithImpl(_$CpInviteMessageEntityImpl _value,
      $Res Function(_$CpInviteMessageEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? desc = freezed,
    Object? type = freezed,
    Object? typeFormat = freezed,
  }) {
    return _then(_$CpInviteMessageEntityImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      typeFormat: freezed == typeFormat
          ? _value.typeFormat
          : typeFormat // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CpInviteMessageEntityImpl implements _CpInviteMessageEntity {
  const _$CpInviteMessageEntityImpl(
      {this.id,
      this.desc,
      this.type,
      @JsonKey(name: 'type_format') this.typeFormat});

  factory _$CpInviteMessageEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$CpInviteMessageEntityImplFromJson(json);

  @override
  final String? id;
  @override
  final String? desc;
  @override
  final String? type;
  @override
  @JsonKey(name: 'type_format')
  final String? typeFormat;

  @override
  String toString() {
    return 'CpInviteMessageEntity(id: $id, desc: $desc, type: $type, typeFormat: $typeFormat)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CpInviteMessageEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.desc, desc) || other.desc == desc) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.typeFormat, typeFormat) ||
                other.typeFormat == typeFormat));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, desc, type, typeFormat);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CpInviteMessageEntityImplCopyWith<_$CpInviteMessageEntityImpl>
      get copyWith => __$$CpInviteMessageEntityImplCopyWithImpl<
          _$CpInviteMessageEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CpInviteMessageEntityImplToJson(
      this,
    );
  }
}

abstract class _CpInviteMessageEntity implements CpInviteMessageEntity {
  const factory _CpInviteMessageEntity(
          {final String? id,
          final String? desc,
          final String? type,
          @JsonKey(name: 'type_format') final String? typeFormat}) =
      _$CpInviteMessageEntityImpl;

  factory _CpInviteMessageEntity.fromJson(Map<String, dynamic> json) =
      _$CpInviteMessageEntityImpl.fromJson;

  @override
  String? get id;
  @override
  String? get desc;
  @override
  String? get type;
  @override
  @JsonKey(name: 'type_format')
  String? get typeFormat;
  @override
  @JsonKey(ignore: true)
  _$$CpInviteMessageEntityImplCopyWith<_$CpInviteMessageEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
