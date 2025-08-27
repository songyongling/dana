// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room_new_player_public_chat_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoomNewPlayerPublicChatEntity _$RoomNewPlayerPublicChatEntityFromJson(
    Map<String, dynamic> json) {
  return _RoomNewPlayerPublicChatEntity.fromJson(json);
}

/// @nodoc
mixin _$RoomNewPlayerPublicChatEntity {
  UserInfo? get userInfo => throw _privateConstructorUsedError;
  String? get type => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomNewPlayerPublicChatEntityCopyWith<RoomNewPlayerPublicChatEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomNewPlayerPublicChatEntityCopyWith<$Res> {
  factory $RoomNewPlayerPublicChatEntityCopyWith(
          RoomNewPlayerPublicChatEntity value,
          $Res Function(RoomNewPlayerPublicChatEntity) then) =
      _$RoomNewPlayerPublicChatEntityCopyWithImpl<$Res,
          RoomNewPlayerPublicChatEntity>;
  @useResult
  $Res call({UserInfo? userInfo, String? type});

  $UserInfoCopyWith<$Res>? get userInfo;
}

/// @nodoc
class _$RoomNewPlayerPublicChatEntityCopyWithImpl<$Res,
        $Val extends RoomNewPlayerPublicChatEntity>
    implements $RoomNewPlayerPublicChatEntityCopyWith<$Res> {
  _$RoomNewPlayerPublicChatEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userInfo = freezed,
    Object? type = freezed,
  }) {
    return _then(_value.copyWith(
      userInfo: freezed == userInfo
          ? _value.userInfo
          : userInfo // ignore: cast_nullable_to_non_nullable
              as UserInfo?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserInfoCopyWith<$Res>? get userInfo {
    if (_value.userInfo == null) {
      return null;
    }

    return $UserInfoCopyWith<$Res>(_value.userInfo!, (value) {
      return _then(_value.copyWith(userInfo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RoomNewPlayerPublicChatEntityImplCopyWith<$Res>
    implements $RoomNewPlayerPublicChatEntityCopyWith<$Res> {
  factory _$$RoomNewPlayerPublicChatEntityImplCopyWith(
          _$RoomNewPlayerPublicChatEntityImpl value,
          $Res Function(_$RoomNewPlayerPublicChatEntityImpl) then) =
      __$$RoomNewPlayerPublicChatEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({UserInfo? userInfo, String? type});

  @override
  $UserInfoCopyWith<$Res>? get userInfo;
}

/// @nodoc
class __$$RoomNewPlayerPublicChatEntityImplCopyWithImpl<$Res>
    extends _$RoomNewPlayerPublicChatEntityCopyWithImpl<$Res,
        _$RoomNewPlayerPublicChatEntityImpl>
    implements _$$RoomNewPlayerPublicChatEntityImplCopyWith<$Res> {
  __$$RoomNewPlayerPublicChatEntityImplCopyWithImpl(
      _$RoomNewPlayerPublicChatEntityImpl _value,
      $Res Function(_$RoomNewPlayerPublicChatEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userInfo = freezed,
    Object? type = freezed,
  }) {
    return _then(_$RoomNewPlayerPublicChatEntityImpl(
      userInfo: freezed == userInfo
          ? _value.userInfo
          : userInfo // ignore: cast_nullable_to_non_nullable
              as UserInfo?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomNewPlayerPublicChatEntityImpl
    implements _RoomNewPlayerPublicChatEntity {
  const _$RoomNewPlayerPublicChatEntityImpl({this.userInfo, this.type});

  factory _$RoomNewPlayerPublicChatEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$RoomNewPlayerPublicChatEntityImplFromJson(json);

  @override
  final UserInfo? userInfo;
  @override
  final String? type;

  @override
  String toString() {
    return 'RoomNewPlayerPublicChatEntity(userInfo: $userInfo, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomNewPlayerPublicChatEntityImpl &&
            (identical(other.userInfo, userInfo) ||
                other.userInfo == userInfo) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, userInfo, type);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomNewPlayerPublicChatEntityImplCopyWith<
          _$RoomNewPlayerPublicChatEntityImpl>
      get copyWith => __$$RoomNewPlayerPublicChatEntityImplCopyWithImpl<
          _$RoomNewPlayerPublicChatEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomNewPlayerPublicChatEntityImplToJson(
      this,
    );
  }
}

abstract class _RoomNewPlayerPublicChatEntity
    implements RoomNewPlayerPublicChatEntity {
  const factory _RoomNewPlayerPublicChatEntity(
      {final UserInfo? userInfo,
      final String? type}) = _$RoomNewPlayerPublicChatEntityImpl;

  factory _RoomNewPlayerPublicChatEntity.fromJson(Map<String, dynamic> json) =
      _$RoomNewPlayerPublicChatEntityImpl.fromJson;

  @override
  UserInfo? get userInfo;
  @override
  String? get type;
  @override
  @JsonKey(ignore: true)
  _$$RoomNewPlayerPublicChatEntityImplCopyWith<
          _$RoomNewPlayerPublicChatEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UserInfo _$UserInfoFromJson(Map<String, dynamic> json) {
  return _UserInfo.fromJson(json);
}

/// @nodoc
mixin _$UserInfo {
  @JsonKey(name: 'head_img')
  String? get headImg => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserInfoCopyWith<UserInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserInfoCopyWith<$Res> {
  factory $UserInfoCopyWith(UserInfo value, $Res Function(UserInfo) then) =
      _$UserInfoCopyWithImpl<$Res, UserInfo>;
  @useResult
  $Res call(
      {@JsonKey(name: 'head_img') String? headImg,
      String? nickname,
      String? uid});
}

/// @nodoc
class _$UserInfoCopyWithImpl<$Res, $Val extends UserInfo>
    implements $UserInfoCopyWith<$Res> {
  _$UserInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? headImg = freezed,
    Object? nickname = freezed,
    Object? uid = freezed,
  }) {
    return _then(_value.copyWith(
      headImg: freezed == headImg
          ? _value.headImg
          : headImg // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserInfoImplCopyWith<$Res>
    implements $UserInfoCopyWith<$Res> {
  factory _$$UserInfoImplCopyWith(
          _$UserInfoImpl value, $Res Function(_$UserInfoImpl) then) =
      __$$UserInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'head_img') String? headImg,
      String? nickname,
      String? uid});
}

/// @nodoc
class __$$UserInfoImplCopyWithImpl<$Res>
    extends _$UserInfoCopyWithImpl<$Res, _$UserInfoImpl>
    implements _$$UserInfoImplCopyWith<$Res> {
  __$$UserInfoImplCopyWithImpl(
      _$UserInfoImpl _value, $Res Function(_$UserInfoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? headImg = freezed,
    Object? nickname = freezed,
    Object? uid = freezed,
  }) {
    return _then(_$UserInfoImpl(
      headImg: freezed == headImg
          ? _value.headImg
          : headImg // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserInfoImpl implements _UserInfo {
  const _$UserInfoImpl(
      {@JsonKey(name: 'head_img') this.headImg, this.nickname, this.uid});

  factory _$UserInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserInfoImplFromJson(json);

  @override
  @JsonKey(name: 'head_img')
  final String? headImg;
  @override
  final String? nickname;
  @override
  final String? uid;

  @override
  String toString() {
    return 'UserInfo(headImg: $headImg, nickname: $nickname, uid: $uid)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserInfoImpl &&
            (identical(other.headImg, headImg) || other.headImg == headImg) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.uid, uid) || other.uid == uid));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, headImg, nickname, uid);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserInfoImplCopyWith<_$UserInfoImpl> get copyWith =>
      __$$UserInfoImplCopyWithImpl<_$UserInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserInfoImplToJson(
      this,
    );
  }
}

abstract class _UserInfo implements UserInfo {
  const factory _UserInfo(
      {@JsonKey(name: 'head_img') final String? headImg,
      final String? nickname,
      final String? uid}) = _$UserInfoImpl;

  factory _UserInfo.fromJson(Map<String, dynamic> json) =
      _$UserInfoImpl.fromJson;

  @override
  @JsonKey(name: 'head_img')
  String? get headImg;
  @override
  String? get nickname;
  @override
  String? get uid;
  @override
  @JsonKey(ignore: true)
  _$$UserInfoImplCopyWith<_$UserInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
