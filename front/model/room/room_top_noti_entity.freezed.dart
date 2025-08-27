// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room_top_noti_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoomTopNotiEntity _$RoomTopNotiEntityFromJson(Map<String, dynamic> json) {
  return _RoomTopNotiEntity.fromJson(json);
}

/// @nodoc
mixin _$RoomTopNotiEntity {
  String? get msg => throw _privateConstructorUsedError;
  String? get propId => throw _privateConstructorUsedError;
  Preform? get preform => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomTopNotiEntityCopyWith<RoomTopNotiEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomTopNotiEntityCopyWith<$Res> {
  factory $RoomTopNotiEntityCopyWith(
          RoomTopNotiEntity value, $Res Function(RoomTopNotiEntity) then) =
      _$RoomTopNotiEntityCopyWithImpl<$Res, RoomTopNotiEntity>;
  @useResult
  $Res call({String? msg, String? propId, Preform? preform});

  $PreformCopyWith<$Res>? get preform;
}

/// @nodoc
class _$RoomTopNotiEntityCopyWithImpl<$Res, $Val extends RoomTopNotiEntity>
    implements $RoomTopNotiEntityCopyWith<$Res> {
  _$RoomTopNotiEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? msg = freezed,
    Object? propId = freezed,
    Object? preform = freezed,
  }) {
    return _then(_value.copyWith(
      msg: freezed == msg
          ? _value.msg
          : msg // ignore: cast_nullable_to_non_nullable
              as String?,
      propId: freezed == propId
          ? _value.propId
          : propId // ignore: cast_nullable_to_non_nullable
              as String?,
      preform: freezed == preform
          ? _value.preform
          : preform // ignore: cast_nullable_to_non_nullable
              as Preform?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PreformCopyWith<$Res>? get preform {
    if (_value.preform == null) {
      return null;
    }

    return $PreformCopyWith<$Res>(_value.preform!, (value) {
      return _then(_value.copyWith(preform: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RoomTopNotiEntityImplCopyWith<$Res>
    implements $RoomTopNotiEntityCopyWith<$Res> {
  factory _$$RoomTopNotiEntityImplCopyWith(_$RoomTopNotiEntityImpl value,
          $Res Function(_$RoomTopNotiEntityImpl) then) =
      __$$RoomTopNotiEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? msg, String? propId, Preform? preform});

  @override
  $PreformCopyWith<$Res>? get preform;
}

/// @nodoc
class __$$RoomTopNotiEntityImplCopyWithImpl<$Res>
    extends _$RoomTopNotiEntityCopyWithImpl<$Res, _$RoomTopNotiEntityImpl>
    implements _$$RoomTopNotiEntityImplCopyWith<$Res> {
  __$$RoomTopNotiEntityImplCopyWithImpl(_$RoomTopNotiEntityImpl _value,
      $Res Function(_$RoomTopNotiEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? msg = freezed,
    Object? propId = freezed,
    Object? preform = freezed,
  }) {
    return _then(_$RoomTopNotiEntityImpl(
      msg: freezed == msg
          ? _value.msg
          : msg // ignore: cast_nullable_to_non_nullable
              as String?,
      propId: freezed == propId
          ? _value.propId
          : propId // ignore: cast_nullable_to_non_nullable
              as String?,
      preform: freezed == preform
          ? _value.preform
          : preform // ignore: cast_nullable_to_non_nullable
              as Preform?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomTopNotiEntityImpl implements _RoomTopNotiEntity {
  const _$RoomTopNotiEntityImpl({this.msg, this.propId, this.preform});

  factory _$RoomTopNotiEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomTopNotiEntityImplFromJson(json);

  @override
  final String? msg;
  @override
  final String? propId;
  @override
  final Preform? preform;

  @override
  String toString() {
    return 'RoomTopNotiEntity(msg: $msg, propId: $propId, preform: $preform)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomTopNotiEntityImpl &&
            (identical(other.msg, msg) || other.msg == msg) &&
            (identical(other.propId, propId) || other.propId == propId) &&
            (identical(other.preform, preform) || other.preform == preform));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, msg, propId, preform);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomTopNotiEntityImplCopyWith<_$RoomTopNotiEntityImpl> get copyWith =>
      __$$RoomTopNotiEntityImplCopyWithImpl<_$RoomTopNotiEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomTopNotiEntityImplToJson(
      this,
    );
  }
}

abstract class _RoomTopNotiEntity implements RoomTopNotiEntity {
  const factory _RoomTopNotiEntity(
      {final String? msg,
      final String? propId,
      final Preform? preform}) = _$RoomTopNotiEntityImpl;

  factory _RoomTopNotiEntity.fromJson(Map<String, dynamic> json) =
      _$RoomTopNotiEntityImpl.fromJson;

  @override
  String? get msg;
  @override
  String? get propId;
  @override
  Preform? get preform;
  @override
  @JsonKey(ignore: true)
  _$$RoomTopNotiEntityImplCopyWith<_$RoomTopNotiEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Preform _$PreformFromJson(Map<String, dynamic> json) {
  return _Preform.fromJson(json);
}

/// @nodoc
mixin _$Preform {
  String? get baseMap => throw _privateConstructorUsedError;
  String? get wide => throw _privateConstructorUsedError;
  String? get height => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PreformCopyWith<Preform> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PreformCopyWith<$Res> {
  factory $PreformCopyWith(Preform value, $Res Function(Preform) then) =
      _$PreformCopyWithImpl<$Res, Preform>;
  @useResult
  $Res call({String? baseMap, String? wide, String? height});
}

/// @nodoc
class _$PreformCopyWithImpl<$Res, $Val extends Preform>
    implements $PreformCopyWith<$Res> {
  _$PreformCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseMap = freezed,
    Object? wide = freezed,
    Object? height = freezed,
  }) {
    return _then(_value.copyWith(
      baseMap: freezed == baseMap
          ? _value.baseMap
          : baseMap // ignore: cast_nullable_to_non_nullable
              as String?,
      wide: freezed == wide
          ? _value.wide
          : wide // ignore: cast_nullable_to_non_nullable
              as String?,
      height: freezed == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PreformImplCopyWith<$Res> implements $PreformCopyWith<$Res> {
  factory _$$PreformImplCopyWith(
          _$PreformImpl value, $Res Function(_$PreformImpl) then) =
      __$$PreformImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? baseMap, String? wide, String? height});
}

/// @nodoc
class __$$PreformImplCopyWithImpl<$Res>
    extends _$PreformCopyWithImpl<$Res, _$PreformImpl>
    implements _$$PreformImplCopyWith<$Res> {
  __$$PreformImplCopyWithImpl(
      _$PreformImpl _value, $Res Function(_$PreformImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseMap = freezed,
    Object? wide = freezed,
    Object? height = freezed,
  }) {
    return _then(_$PreformImpl(
      baseMap: freezed == baseMap
          ? _value.baseMap
          : baseMap // ignore: cast_nullable_to_non_nullable
              as String?,
      wide: freezed == wide
          ? _value.wide
          : wide // ignore: cast_nullable_to_non_nullable
              as String?,
      height: freezed == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PreformImpl implements _Preform {
  const _$PreformImpl({this.baseMap, this.wide, this.height});

  factory _$PreformImpl.fromJson(Map<String, dynamic> json) =>
      _$$PreformImplFromJson(json);

  @override
  final String? baseMap;
  @override
  final String? wide;
  @override
  final String? height;

  @override
  String toString() {
    return 'Preform(baseMap: $baseMap, wide: $wide, height: $height)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PreformImpl &&
            (identical(other.baseMap, baseMap) || other.baseMap == baseMap) &&
            (identical(other.wide, wide) || other.wide == wide) &&
            (identical(other.height, height) || other.height == height));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, baseMap, wide, height);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PreformImplCopyWith<_$PreformImpl> get copyWith =>
      __$$PreformImplCopyWithImpl<_$PreformImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PreformImplToJson(
      this,
    );
  }
}

abstract class _Preform implements Preform {
  const factory _Preform(
      {final String? baseMap,
      final String? wide,
      final String? height}) = _$PreformImpl;

  factory _Preform.fromJson(Map<String, dynamic> json) = _$PreformImpl.fromJson;

  @override
  String? get baseMap;
  @override
  String? get wide;
  @override
  String? get height;
  @override
  @JsonKey(ignore: true)
  _$$PreformImplCopyWith<_$PreformImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
