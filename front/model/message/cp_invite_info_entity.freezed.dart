// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cp_invite_info_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CpInviteInfoEntity _$CpInviteInfoEntityFromJson(Map<String, dynamic> json) {
  return _CpInviteInfoEntity.fromJson(json);
}

/// @nodoc
mixin _$CpInviteInfoEntity {
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_info')
  Info? get userInfo => throw _privateConstructorUsedError;
  @JsonKey(name: 'opposite_info')
  Info? get oppositeInfo => throw _privateConstructorUsedError;
  String? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'type_format')
  String? get typeFormat => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CpInviteInfoEntityCopyWith<CpInviteInfoEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CpInviteInfoEntityCopyWith<$Res> {
  factory $CpInviteInfoEntityCopyWith(
          CpInviteInfoEntity value, $Res Function(CpInviteInfoEntity) then) =
      _$CpInviteInfoEntityCopyWithImpl<$Res, CpInviteInfoEntity>;
  @useResult
  $Res call(
      {String? id,
      @JsonKey(name: 'user_info') Info? userInfo,
      @JsonKey(name: 'opposite_info') Info? oppositeInfo,
      String? type,
      @JsonKey(name: 'type_format') String? typeFormat});

  $InfoCopyWith<$Res>? get userInfo;
  $InfoCopyWith<$Res>? get oppositeInfo;
}

/// @nodoc
class _$CpInviteInfoEntityCopyWithImpl<$Res, $Val extends CpInviteInfoEntity>
    implements $CpInviteInfoEntityCopyWith<$Res> {
  _$CpInviteInfoEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userInfo = freezed,
    Object? oppositeInfo = freezed,
    Object? type = freezed,
    Object? typeFormat = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      userInfo: freezed == userInfo
          ? _value.userInfo
          : userInfo // ignore: cast_nullable_to_non_nullable
              as Info?,
      oppositeInfo: freezed == oppositeInfo
          ? _value.oppositeInfo
          : oppositeInfo // ignore: cast_nullable_to_non_nullable
              as Info?,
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

  @override
  @pragma('vm:prefer-inline')
  $InfoCopyWith<$Res>? get userInfo {
    if (_value.userInfo == null) {
      return null;
    }

    return $InfoCopyWith<$Res>(_value.userInfo!, (value) {
      return _then(_value.copyWith(userInfo: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $InfoCopyWith<$Res>? get oppositeInfo {
    if (_value.oppositeInfo == null) {
      return null;
    }

    return $InfoCopyWith<$Res>(_value.oppositeInfo!, (value) {
      return _then(_value.copyWith(oppositeInfo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CpInviteInfoEntityImplCopyWith<$Res>
    implements $CpInviteInfoEntityCopyWith<$Res> {
  factory _$$CpInviteInfoEntityImplCopyWith(_$CpInviteInfoEntityImpl value,
          $Res Function(_$CpInviteInfoEntityImpl) then) =
      __$$CpInviteInfoEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      @JsonKey(name: 'user_info') Info? userInfo,
      @JsonKey(name: 'opposite_info') Info? oppositeInfo,
      String? type,
      @JsonKey(name: 'type_format') String? typeFormat});

  @override
  $InfoCopyWith<$Res>? get userInfo;
  @override
  $InfoCopyWith<$Res>? get oppositeInfo;
}

/// @nodoc
class __$$CpInviteInfoEntityImplCopyWithImpl<$Res>
    extends _$CpInviteInfoEntityCopyWithImpl<$Res, _$CpInviteInfoEntityImpl>
    implements _$$CpInviteInfoEntityImplCopyWith<$Res> {
  __$$CpInviteInfoEntityImplCopyWithImpl(_$CpInviteInfoEntityImpl _value,
      $Res Function(_$CpInviteInfoEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userInfo = freezed,
    Object? oppositeInfo = freezed,
    Object? type = freezed,
    Object? typeFormat = freezed,
  }) {
    return _then(_$CpInviteInfoEntityImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      userInfo: freezed == userInfo
          ? _value.userInfo
          : userInfo // ignore: cast_nullable_to_non_nullable
              as Info?,
      oppositeInfo: freezed == oppositeInfo
          ? _value.oppositeInfo
          : oppositeInfo // ignore: cast_nullable_to_non_nullable
              as Info?,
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
class _$CpInviteInfoEntityImpl implements _CpInviteInfoEntity {
  const _$CpInviteInfoEntityImpl(
      {this.id,
      @JsonKey(name: 'user_info') this.userInfo,
      @JsonKey(name: 'opposite_info') this.oppositeInfo,
      this.type,
      @JsonKey(name: 'type_format') this.typeFormat});

  factory _$CpInviteInfoEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$CpInviteInfoEntityImplFromJson(json);

  @override
  final String? id;
  @override
  @JsonKey(name: 'user_info')
  final Info? userInfo;
  @override
  @JsonKey(name: 'opposite_info')
  final Info? oppositeInfo;
  @override
  final String? type;
  @override
  @JsonKey(name: 'type_format')
  final String? typeFormat;

  @override
  String toString() {
    return 'CpInviteInfoEntity(id: $id, userInfo: $userInfo, oppositeInfo: $oppositeInfo, type: $type, typeFormat: $typeFormat)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CpInviteInfoEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userInfo, userInfo) ||
                other.userInfo == userInfo) &&
            (identical(other.oppositeInfo, oppositeInfo) ||
                other.oppositeInfo == oppositeInfo) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.typeFormat, typeFormat) ||
                other.typeFormat == typeFormat));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, userInfo, oppositeInfo, type, typeFormat);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CpInviteInfoEntityImplCopyWith<_$CpInviteInfoEntityImpl> get copyWith =>
      __$$CpInviteInfoEntityImplCopyWithImpl<_$CpInviteInfoEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CpInviteInfoEntityImplToJson(
      this,
    );
  }
}

abstract class _CpInviteInfoEntity implements CpInviteInfoEntity {
  const factory _CpInviteInfoEntity(
          {final String? id,
          @JsonKey(name: 'user_info') final Info? userInfo,
          @JsonKey(name: 'opposite_info') final Info? oppositeInfo,
          final String? type,
          @JsonKey(name: 'type_format') final String? typeFormat}) =
      _$CpInviteInfoEntityImpl;

  factory _CpInviteInfoEntity.fromJson(Map<String, dynamic> json) =
      _$CpInviteInfoEntityImpl.fromJson;

  @override
  String? get id;
  @override
  @JsonKey(name: 'user_info')
  Info? get userInfo;
  @override
  @JsonKey(name: 'opposite_info')
  Info? get oppositeInfo;
  @override
  String? get type;
  @override
  @JsonKey(name: 'type_format')
  String? get typeFormat;
  @override
  @JsonKey(ignore: true)
  _$$CpInviteInfoEntityImplCopyWith<_$CpInviteInfoEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Info _$InfoFromJson(Map<String, dynamic> json) {
  return _Info.fromJson(json);
}

/// @nodoc
mixin _$Info {
  String? get uid => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  @JsonKey(name: 'head_img')
  String? get headImg => throw _privateConstructorUsedError;
  String? get sex => throw _privateConstructorUsedError;
  String? get desc => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InfoCopyWith<Info> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InfoCopyWith<$Res> {
  factory $InfoCopyWith(Info value, $Res Function(Info) then) =
      _$InfoCopyWithImpl<$Res, Info>;
  @useResult
  $Res call(
      {String? uid,
      String? nickname,
      @JsonKey(name: 'head_img') String? headImg,
      String? sex,
      String? desc});
}

/// @nodoc
class _$InfoCopyWithImpl<$Res, $Val extends Info>
    implements $InfoCopyWith<$Res> {
  _$InfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? nickname = freezed,
    Object? headImg = freezed,
    Object? sex = freezed,
    Object? desc = freezed,
  }) {
    return _then(_value.copyWith(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      headImg: freezed == headImg
          ? _value.headImg
          : headImg // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: freezed == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as String?,
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InfoImplCopyWith<$Res> implements $InfoCopyWith<$Res> {
  factory _$$InfoImplCopyWith(
          _$InfoImpl value, $Res Function(_$InfoImpl) then) =
      __$$InfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? uid,
      String? nickname,
      @JsonKey(name: 'head_img') String? headImg,
      String? sex,
      String? desc});
}

/// @nodoc
class __$$InfoImplCopyWithImpl<$Res>
    extends _$InfoCopyWithImpl<$Res, _$InfoImpl>
    implements _$$InfoImplCopyWith<$Res> {
  __$$InfoImplCopyWithImpl(_$InfoImpl _value, $Res Function(_$InfoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? nickname = freezed,
    Object? headImg = freezed,
    Object? sex = freezed,
    Object? desc = freezed,
  }) {
    return _then(_$InfoImpl(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      headImg: freezed == headImg
          ? _value.headImg
          : headImg // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: freezed == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as String?,
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InfoImpl implements _Info {
  const _$InfoImpl(
      {this.uid,
      this.nickname,
      @JsonKey(name: 'head_img') this.headImg,
      this.sex,
      this.desc});

  factory _$InfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$InfoImplFromJson(json);

  @override
  final String? uid;
  @override
  final String? nickname;
  @override
  @JsonKey(name: 'head_img')
  final String? headImg;
  @override
  final String? sex;
  @override
  final String? desc;

  @override
  String toString() {
    return 'Info(uid: $uid, nickname: $nickname, headImg: $headImg, sex: $sex, desc: $desc)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InfoImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.headImg, headImg) || other.headImg == headImg) &&
            (identical(other.sex, sex) || other.sex == sex) &&
            (identical(other.desc, desc) || other.desc == desc));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, uid, nickname, headImg, sex, desc);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InfoImplCopyWith<_$InfoImpl> get copyWith =>
      __$$InfoImplCopyWithImpl<_$InfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InfoImplToJson(
      this,
    );
  }
}

abstract class _Info implements Info {
  const factory _Info(
      {final String? uid,
      final String? nickname,
      @JsonKey(name: 'head_img') final String? headImg,
      final String? sex,
      final String? desc}) = _$InfoImpl;

  factory _Info.fromJson(Map<String, dynamic> json) = _$InfoImpl.fromJson;

  @override
  String? get uid;
  @override
  String? get nickname;
  @override
  @JsonKey(name: 'head_img')
  String? get headImg;
  @override
  String? get sex;
  @override
  String? get desc;
  @override
  @JsonKey(ignore: true)
  _$$InfoImplCopyWith<_$InfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
