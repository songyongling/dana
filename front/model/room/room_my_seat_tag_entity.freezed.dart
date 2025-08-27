// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room_my_seat_tag_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoomMySeatTagEntity _$RoomMySeatTagEntityFromJson(Map<String, dynamic> json) {
  return _RoomMySeatTagEntity.fromJson(json);
}

/// @nodoc
mixin _$RoomMySeatTagEntity {
  Con? get con => throw _privateConstructorUsedError;
  List<StyleAry>? get styleAry => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomMySeatTagEntityCopyWith<RoomMySeatTagEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomMySeatTagEntityCopyWith<$Res> {
  factory $RoomMySeatTagEntityCopyWith(
          RoomMySeatTagEntity value, $Res Function(RoomMySeatTagEntity) then) =
      _$RoomMySeatTagEntityCopyWithImpl<$Res, RoomMySeatTagEntity>;
  @useResult
  $Res call({Con? con, List<StyleAry>? styleAry});

  $ConCopyWith<$Res>? get con;
}

/// @nodoc
class _$RoomMySeatTagEntityCopyWithImpl<$Res, $Val extends RoomMySeatTagEntity>
    implements $RoomMySeatTagEntityCopyWith<$Res> {
  _$RoomMySeatTagEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? con = freezed,
    Object? styleAry = freezed,
  }) {
    return _then(_value.copyWith(
      con: freezed == con
          ? _value.con
          : con // ignore: cast_nullable_to_non_nullable
              as Con?,
      styleAry: freezed == styleAry
          ? _value.styleAry
          : styleAry // ignore: cast_nullable_to_non_nullable
              as List<StyleAry>?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ConCopyWith<$Res>? get con {
    if (_value.con == null) {
      return null;
    }

    return $ConCopyWith<$Res>(_value.con!, (value) {
      return _then(_value.copyWith(con: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RoomMySeatTagEntityImplCopyWith<$Res>
    implements $RoomMySeatTagEntityCopyWith<$Res> {
  factory _$$RoomMySeatTagEntityImplCopyWith(_$RoomMySeatTagEntityImpl value,
          $Res Function(_$RoomMySeatTagEntityImpl) then) =
      __$$RoomMySeatTagEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Con? con, List<StyleAry>? styleAry});

  @override
  $ConCopyWith<$Res>? get con;
}

/// @nodoc
class __$$RoomMySeatTagEntityImplCopyWithImpl<$Res>
    extends _$RoomMySeatTagEntityCopyWithImpl<$Res, _$RoomMySeatTagEntityImpl>
    implements _$$RoomMySeatTagEntityImplCopyWith<$Res> {
  __$$RoomMySeatTagEntityImplCopyWithImpl(_$RoomMySeatTagEntityImpl _value,
      $Res Function(_$RoomMySeatTagEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? con = freezed,
    Object? styleAry = freezed,
  }) {
    return _then(_$RoomMySeatTagEntityImpl(
      con: freezed == con
          ? _value.con
          : con // ignore: cast_nullable_to_non_nullable
              as Con?,
      styleAry: freezed == styleAry
          ? _value._styleAry
          : styleAry // ignore: cast_nullable_to_non_nullable
              as List<StyleAry>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomMySeatTagEntityImpl implements _RoomMySeatTagEntity {
  const _$RoomMySeatTagEntityImpl({this.con, final List<StyleAry>? styleAry})
      : _styleAry = styleAry;

  factory _$RoomMySeatTagEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomMySeatTagEntityImplFromJson(json);

  @override
  final Con? con;
  final List<StyleAry>? _styleAry;
  @override
  List<StyleAry>? get styleAry {
    final value = _styleAry;
    if (value == null) return null;
    if (_styleAry is EqualUnmodifiableListView) return _styleAry;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'RoomMySeatTagEntity(con: $con, styleAry: $styleAry)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomMySeatTagEntityImpl &&
            (identical(other.con, con) || other.con == con) &&
            const DeepCollectionEquality().equals(other._styleAry, _styleAry));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, con, const DeepCollectionEquality().hash(_styleAry));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomMySeatTagEntityImplCopyWith<_$RoomMySeatTagEntityImpl> get copyWith =>
      __$$RoomMySeatTagEntityImplCopyWithImpl<_$RoomMySeatTagEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomMySeatTagEntityImplToJson(
      this,
    );
  }
}

abstract class _RoomMySeatTagEntity implements RoomMySeatTagEntity {
  const factory _RoomMySeatTagEntity(
      {final Con? con,
      final List<StyleAry>? styleAry}) = _$RoomMySeatTagEntityImpl;

  factory _RoomMySeatTagEntity.fromJson(Map<String, dynamic> json) =
      _$RoomMySeatTagEntityImpl.fromJson;

  @override
  Con? get con;
  @override
  List<StyleAry>? get styleAry;
  @override
  @JsonKey(ignore: true)
  _$$RoomMySeatTagEntityImplCopyWith<_$RoomMySeatTagEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Con _$ConFromJson(Map<String, dynamic> json) {
  return _Con.fromJson(json);
}

/// @nodoc
mixin _$Con {
  String? get msg => throw _privateConstructorUsedError;
  @JsonKey(name: 'style_id')
  String? get styleId => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ConCopyWith<Con> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConCopyWith<$Res> {
  factory $ConCopyWith(Con value, $Res Function(Con) then) =
      _$ConCopyWithImpl<$Res, Con>;
  @useResult
  $Res call(
      {String? msg,
      @JsonKey(name: 'style_id') String? styleId,
      String? status});
}

/// @nodoc
class _$ConCopyWithImpl<$Res, $Val extends Con> implements $ConCopyWith<$Res> {
  _$ConCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? msg = freezed,
    Object? styleId = freezed,
    Object? status = freezed,
  }) {
    return _then(_value.copyWith(
      msg: freezed == msg
          ? _value.msg
          : msg // ignore: cast_nullable_to_non_nullable
              as String?,
      styleId: freezed == styleId
          ? _value.styleId
          : styleId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ConImplCopyWith<$Res> implements $ConCopyWith<$Res> {
  factory _$$ConImplCopyWith(_$ConImpl value, $Res Function(_$ConImpl) then) =
      __$$ConImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? msg,
      @JsonKey(name: 'style_id') String? styleId,
      String? status});
}

/// @nodoc
class __$$ConImplCopyWithImpl<$Res> extends _$ConCopyWithImpl<$Res, _$ConImpl>
    implements _$$ConImplCopyWith<$Res> {
  __$$ConImplCopyWithImpl(_$ConImpl _value, $Res Function(_$ConImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? msg = freezed,
    Object? styleId = freezed,
    Object? status = freezed,
  }) {
    return _then(_$ConImpl(
      msg: freezed == msg
          ? _value.msg
          : msg // ignore: cast_nullable_to_non_nullable
              as String?,
      styleId: freezed == styleId
          ? _value.styleId
          : styleId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ConImpl implements _Con {
  const _$ConImpl(
      {this.msg, @JsonKey(name: 'style_id') this.styleId, this.status});

  factory _$ConImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConImplFromJson(json);

  @override
  final String? msg;
  @override
  @JsonKey(name: 'style_id')
  final String? styleId;
  @override
  final String? status;

  @override
  String toString() {
    return 'Con(msg: $msg, styleId: $styleId, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConImpl &&
            (identical(other.msg, msg) || other.msg == msg) &&
            (identical(other.styleId, styleId) || other.styleId == styleId) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, msg, styleId, status);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ConImplCopyWith<_$ConImpl> get copyWith =>
      __$$ConImplCopyWithImpl<_$ConImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ConImplToJson(
      this,
    );
  }
}

abstract class _Con implements Con {
  const factory _Con(
      {final String? msg,
      @JsonKey(name: 'style_id') final String? styleId,
      final String? status}) = _$ConImpl;

  factory _Con.fromJson(Map<String, dynamic> json) = _$ConImpl.fromJson;

  @override
  String? get msg;
  @override
  @JsonKey(name: 'style_id')
  String? get styleId;
  @override
  String? get status;
  @override
  @JsonKey(ignore: true)
  _$$ConImplCopyWith<_$ConImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StyleAry _$StyleAryFromJson(Map<String, dynamic> json) {
  return _StyleAry.fromJson(json);
}

/// @nodoc
mixin _$StyleAry {
  String? get id => throw _privateConstructorUsedError;
  String? get img => throw _privateConstructorUsedError;
  String? get expire => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StyleAryCopyWith<StyleAry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StyleAryCopyWith<$Res> {
  factory $StyleAryCopyWith(StyleAry value, $Res Function(StyleAry) then) =
      _$StyleAryCopyWithImpl<$Res, StyleAry>;
  @useResult
  $Res call({String? id, String? img, String? expire});
}

/// @nodoc
class _$StyleAryCopyWithImpl<$Res, $Val extends StyleAry>
    implements $StyleAryCopyWith<$Res> {
  _$StyleAryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? img = freezed,
    Object? expire = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      expire: freezed == expire
          ? _value.expire
          : expire // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StyleAryImplCopyWith<$Res>
    implements $StyleAryCopyWith<$Res> {
  factory _$$StyleAryImplCopyWith(
          _$StyleAryImpl value, $Res Function(_$StyleAryImpl) then) =
      __$$StyleAryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? id, String? img, String? expire});
}

/// @nodoc
class __$$StyleAryImplCopyWithImpl<$Res>
    extends _$StyleAryCopyWithImpl<$Res, _$StyleAryImpl>
    implements _$$StyleAryImplCopyWith<$Res> {
  __$$StyleAryImplCopyWithImpl(
      _$StyleAryImpl _value, $Res Function(_$StyleAryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? img = freezed,
    Object? expire = freezed,
  }) {
    return _then(_$StyleAryImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      expire: freezed == expire
          ? _value.expire
          : expire // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StyleAryImpl implements _StyleAry {
  const _$StyleAryImpl({this.id, this.img, this.expire});

  factory _$StyleAryImpl.fromJson(Map<String, dynamic> json) =>
      _$$StyleAryImplFromJson(json);

  @override
  final String? id;
  @override
  final String? img;
  @override
  final String? expire;

  @override
  String toString() {
    return 'StyleAry(id: $id, img: $img, expire: $expire)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StyleAryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.img, img) || other.img == img) &&
            (identical(other.expire, expire) || other.expire == expire));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, img, expire);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StyleAryImplCopyWith<_$StyleAryImpl> get copyWith =>
      __$$StyleAryImplCopyWithImpl<_$StyleAryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StyleAryImplToJson(
      this,
    );
  }
}

abstract class _StyleAry implements StyleAry {
  const factory _StyleAry(
      {final String? id,
      final String? img,
      final String? expire}) = _$StyleAryImpl;

  factory _StyleAry.fromJson(Map<String, dynamic> json) =
      _$StyleAryImpl.fromJson;

  @override
  String? get id;
  @override
  String? get img;
  @override
  String? get expire;
  @override
  @JsonKey(ignore: true)
  _$$StyleAryImplCopyWith<_$StyleAryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
