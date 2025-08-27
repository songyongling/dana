// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'check_audit_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CheckAuditEntity _$CheckAuditEntityFromJson(Map<String, dynamic> json) {
  return _CheckAuditEntity.fromJson(json);
}

/// @nodoc
mixin _$CheckAuditEntity {
  Dev? get dev => throw _privateConstructorUsedError;
  Dev? get online => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CheckAuditEntityCopyWith<CheckAuditEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckAuditEntityCopyWith<$Res> {
  factory $CheckAuditEntityCopyWith(
          CheckAuditEntity value, $Res Function(CheckAuditEntity) then) =
      _$CheckAuditEntityCopyWithImpl<$Res, CheckAuditEntity>;
  @useResult
  $Res call({Dev? dev, Dev? online, String? status});

  $DevCopyWith<$Res>? get dev;
  $DevCopyWith<$Res>? get online;
}

/// @nodoc
class _$CheckAuditEntityCopyWithImpl<$Res, $Val extends CheckAuditEntity>
    implements $CheckAuditEntityCopyWith<$Res> {
  _$CheckAuditEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dev = freezed,
    Object? online = freezed,
    Object? status = freezed,
  }) {
    return _then(_value.copyWith(
      dev: freezed == dev
          ? _value.dev
          : dev // ignore: cast_nullable_to_non_nullable
              as Dev?,
      online: freezed == online
          ? _value.online
          : online // ignore: cast_nullable_to_non_nullable
              as Dev?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DevCopyWith<$Res>? get dev {
    if (_value.dev == null) {
      return null;
    }

    return $DevCopyWith<$Res>(_value.dev!, (value) {
      return _then(_value.copyWith(dev: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $DevCopyWith<$Res>? get online {
    if (_value.online == null) {
      return null;
    }

    return $DevCopyWith<$Res>(_value.online!, (value) {
      return _then(_value.copyWith(online: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CheckAuditEntityImplCopyWith<$Res>
    implements $CheckAuditEntityCopyWith<$Res> {
  factory _$$CheckAuditEntityImplCopyWith(_$CheckAuditEntityImpl value,
          $Res Function(_$CheckAuditEntityImpl) then) =
      __$$CheckAuditEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Dev? dev, Dev? online, String? status});

  @override
  $DevCopyWith<$Res>? get dev;
  @override
  $DevCopyWith<$Res>? get online;
}

/// @nodoc
class __$$CheckAuditEntityImplCopyWithImpl<$Res>
    extends _$CheckAuditEntityCopyWithImpl<$Res, _$CheckAuditEntityImpl>
    implements _$$CheckAuditEntityImplCopyWith<$Res> {
  __$$CheckAuditEntityImplCopyWithImpl(_$CheckAuditEntityImpl _value,
      $Res Function(_$CheckAuditEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dev = freezed,
    Object? online = freezed,
    Object? status = freezed,
  }) {
    return _then(_$CheckAuditEntityImpl(
      dev: freezed == dev
          ? _value.dev
          : dev // ignore: cast_nullable_to_non_nullable
              as Dev?,
      online: freezed == online
          ? _value.online
          : online // ignore: cast_nullable_to_non_nullable
              as Dev?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CheckAuditEntityImpl implements _CheckAuditEntity {
  const _$CheckAuditEntityImpl({this.dev, this.online, this.status});

  factory _$CheckAuditEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckAuditEntityImplFromJson(json);

  @override
  final Dev? dev;
  @override
  final Dev? online;
  @override
  final String? status;

  @override
  String toString() {
    return 'CheckAuditEntity(dev: $dev, online: $online, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckAuditEntityImpl &&
            (identical(other.dev, dev) || other.dev == dev) &&
            (identical(other.online, online) || other.online == online) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, dev, online, status);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckAuditEntityImplCopyWith<_$CheckAuditEntityImpl> get copyWith =>
      __$$CheckAuditEntityImplCopyWithImpl<_$CheckAuditEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckAuditEntityImplToJson(
      this,
    );
  }
}

abstract class _CheckAuditEntity implements CheckAuditEntity {
  const factory _CheckAuditEntity(
      {final Dev? dev,
      final Dev? online,
      final String? status}) = _$CheckAuditEntityImpl;

  factory _CheckAuditEntity.fromJson(Map<String, dynamic> json) =
      _$CheckAuditEntityImpl.fromJson;

  @override
  Dev? get dev;
  @override
  Dev? get online;
  @override
  String? get status;
  @override
  @JsonKey(ignore: true)
  _$$CheckAuditEntityImplCopyWith<_$CheckAuditEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Dev _$DevFromJson(Map<String, dynamic> json) {
  return _Dev.fromJson(json);
}

/// @nodoc
mixin _$Dev {
  String? get main => throw _privateConstructorUsedError;
  String? get passport => throw _privateConstructorUsedError;
  String? get pic => throw _privateConstructorUsedError;
  String? get h5 => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DevCopyWith<Dev> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DevCopyWith<$Res> {
  factory $DevCopyWith(Dev value, $Res Function(Dev) then) =
      _$DevCopyWithImpl<$Res, Dev>;
  @useResult
  $Res call({String? main, String? passport, String? pic, String? h5});
}

/// @nodoc
class _$DevCopyWithImpl<$Res, $Val extends Dev> implements $DevCopyWith<$Res> {
  _$DevCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? main = freezed,
    Object? passport = freezed,
    Object? pic = freezed,
    Object? h5 = freezed,
  }) {
    return _then(_value.copyWith(
      main: freezed == main
          ? _value.main
          : main // ignore: cast_nullable_to_non_nullable
              as String?,
      passport: freezed == passport
          ? _value.passport
          : passport // ignore: cast_nullable_to_non_nullable
              as String?,
      pic: freezed == pic
          ? _value.pic
          : pic // ignore: cast_nullable_to_non_nullable
              as String?,
      h5: freezed == h5
          ? _value.h5
          : h5 // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DevImplCopyWith<$Res> implements $DevCopyWith<$Res> {
  factory _$$DevImplCopyWith(_$DevImpl value, $Res Function(_$DevImpl) then) =
      __$$DevImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? main, String? passport, String? pic, String? h5});
}

/// @nodoc
class __$$DevImplCopyWithImpl<$Res> extends _$DevCopyWithImpl<$Res, _$DevImpl>
    implements _$$DevImplCopyWith<$Res> {
  __$$DevImplCopyWithImpl(_$DevImpl _value, $Res Function(_$DevImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? main = freezed,
    Object? passport = freezed,
    Object? pic = freezed,
    Object? h5 = freezed,
  }) {
    return _then(_$DevImpl(
      main: freezed == main
          ? _value.main
          : main // ignore: cast_nullable_to_non_nullable
              as String?,
      passport: freezed == passport
          ? _value.passport
          : passport // ignore: cast_nullable_to_non_nullable
              as String?,
      pic: freezed == pic
          ? _value.pic
          : pic // ignore: cast_nullable_to_non_nullable
              as String?,
      h5: freezed == h5
          ? _value.h5
          : h5 // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DevImpl implements _Dev {
  const _$DevImpl({this.main, this.passport, this.pic, this.h5});

  factory _$DevImpl.fromJson(Map<String, dynamic> json) =>
      _$$DevImplFromJson(json);

  @override
  final String? main;
  @override
  final String? passport;
  @override
  final String? pic;
  @override
  final String? h5;

  @override
  String toString() {
    return 'Dev(main: $main, passport: $passport, pic: $pic, h5: $h5)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DevImpl &&
            (identical(other.main, main) || other.main == main) &&
            (identical(other.passport, passport) ||
                other.passport == passport) &&
            (identical(other.pic, pic) || other.pic == pic) &&
            (identical(other.h5, h5) || other.h5 == h5));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, main, passport, pic, h5);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DevImplCopyWith<_$DevImpl> get copyWith =>
      __$$DevImplCopyWithImpl<_$DevImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DevImplToJson(
      this,
    );
  }
}

abstract class _Dev implements Dev {
  const factory _Dev(
      {final String? main,
      final String? passport,
      final String? pic,
      final String? h5}) = _$DevImpl;

  factory _Dev.fromJson(Map<String, dynamic> json) = _$DevImpl.fromJson;

  @override
  String? get main;
  @override
  String? get passport;
  @override
  String? get pic;
  @override
  String? get h5;
  @override
  @JsonKey(ignore: true)
  _$$DevImplCopyWith<_$DevImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
