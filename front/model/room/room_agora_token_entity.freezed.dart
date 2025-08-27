// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room_agora_token_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoomAgoraTokenEntity _$RoomAgoraTokenEntityFromJson(Map<String, dynamic> json) {
  return _RoomAgoraTokenEntity.fromJson(json);
}

/// @nodoc
mixin _$RoomAgoraTokenEntity {
  String? get uid => throw _privateConstructorUsedError;
  String? get channel => throw _privateConstructorUsedError;
  String? get token => throw _privateConstructorUsedError;
  String? get expire => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomAgoraTokenEntityCopyWith<RoomAgoraTokenEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomAgoraTokenEntityCopyWith<$Res> {
  factory $RoomAgoraTokenEntityCopyWith(RoomAgoraTokenEntity value,
          $Res Function(RoomAgoraTokenEntity) then) =
      _$RoomAgoraTokenEntityCopyWithImpl<$Res, RoomAgoraTokenEntity>;
  @useResult
  $Res call({String? uid, String? channel, String? token, String? expire});
}

/// @nodoc
class _$RoomAgoraTokenEntityCopyWithImpl<$Res,
        $Val extends RoomAgoraTokenEntity>
    implements $RoomAgoraTokenEntityCopyWith<$Res> {
  _$RoomAgoraTokenEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? channel = freezed,
    Object? token = freezed,
    Object? expire = freezed,
  }) {
    return _then(_value.copyWith(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      channel: freezed == channel
          ? _value.channel
          : channel // ignore: cast_nullable_to_non_nullable
              as String?,
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
      expire: freezed == expire
          ? _value.expire
          : expire // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoomAgoraTokenEntityImplCopyWith<$Res>
    implements $RoomAgoraTokenEntityCopyWith<$Res> {
  factory _$$RoomAgoraTokenEntityImplCopyWith(_$RoomAgoraTokenEntityImpl value,
          $Res Function(_$RoomAgoraTokenEntityImpl) then) =
      __$$RoomAgoraTokenEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? uid, String? channel, String? token, String? expire});
}

/// @nodoc
class __$$RoomAgoraTokenEntityImplCopyWithImpl<$Res>
    extends _$RoomAgoraTokenEntityCopyWithImpl<$Res, _$RoomAgoraTokenEntityImpl>
    implements _$$RoomAgoraTokenEntityImplCopyWith<$Res> {
  __$$RoomAgoraTokenEntityImplCopyWithImpl(_$RoomAgoraTokenEntityImpl _value,
      $Res Function(_$RoomAgoraTokenEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? channel = freezed,
    Object? token = freezed,
    Object? expire = freezed,
  }) {
    return _then(_$RoomAgoraTokenEntityImpl(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      channel: freezed == channel
          ? _value.channel
          : channel // ignore: cast_nullable_to_non_nullable
              as String?,
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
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
class _$RoomAgoraTokenEntityImpl implements _RoomAgoraTokenEntity {
  const _$RoomAgoraTokenEntityImpl(
      {this.uid, this.channel, this.token, this.expire});

  factory _$RoomAgoraTokenEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomAgoraTokenEntityImplFromJson(json);

  @override
  final String? uid;
  @override
  final String? channel;
  @override
  final String? token;
  @override
  final String? expire;

  @override
  String toString() {
    return 'RoomAgoraTokenEntity(uid: $uid, channel: $channel, token: $token, expire: $expire)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomAgoraTokenEntityImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.channel, channel) || other.channel == channel) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.expire, expire) || other.expire == expire));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, uid, channel, token, expire);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomAgoraTokenEntityImplCopyWith<_$RoomAgoraTokenEntityImpl>
      get copyWith =>
          __$$RoomAgoraTokenEntityImplCopyWithImpl<_$RoomAgoraTokenEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomAgoraTokenEntityImplToJson(
      this,
    );
  }
}

abstract class _RoomAgoraTokenEntity implements RoomAgoraTokenEntity {
  const factory _RoomAgoraTokenEntity(
      {final String? uid,
      final String? channel,
      final String? token,
      final String? expire}) = _$RoomAgoraTokenEntityImpl;

  factory _RoomAgoraTokenEntity.fromJson(Map<String, dynamic> json) =
      _$RoomAgoraTokenEntityImpl.fromJson;

  @override
  String? get uid;
  @override
  String? get channel;
  @override
  String? get token;
  @override
  String? get expire;
  @override
  @JsonKey(ignore: true)
  _$$RoomAgoraTokenEntityImplCopyWith<_$RoomAgoraTokenEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
