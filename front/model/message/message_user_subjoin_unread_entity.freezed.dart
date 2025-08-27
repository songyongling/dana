// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_user_subjoin_unread_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MessageUserSubjoinUnreadEntity _$MessageUserSubjoinUnreadEntityFromJson(
    Map<String, dynamic> json) {
  return _MessageUserSubjoinUnreadEntity.fromJson(json);
}

/// @nodoc
mixin _$MessageUserSubjoinUnreadEntity {
  String? get uid => throw _privateConstructorUsedError;
  String? get unreadCount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MessageUserSubjoinUnreadEntityCopyWith<MessageUserSubjoinUnreadEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageUserSubjoinUnreadEntityCopyWith<$Res> {
  factory $MessageUserSubjoinUnreadEntityCopyWith(
          MessageUserSubjoinUnreadEntity value,
          $Res Function(MessageUserSubjoinUnreadEntity) then) =
      _$MessageUserSubjoinUnreadEntityCopyWithImpl<$Res,
          MessageUserSubjoinUnreadEntity>;
  @useResult
  $Res call({String? uid, String? unreadCount});
}

/// @nodoc
class _$MessageUserSubjoinUnreadEntityCopyWithImpl<$Res,
        $Val extends MessageUserSubjoinUnreadEntity>
    implements $MessageUserSubjoinUnreadEntityCopyWith<$Res> {
  _$MessageUserSubjoinUnreadEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? unreadCount = freezed,
  }) {
    return _then(_value.copyWith(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      unreadCount: freezed == unreadCount
          ? _value.unreadCount
          : unreadCount // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MessageUserSubjoinUnreadEntityImplCopyWith<$Res>
    implements $MessageUserSubjoinUnreadEntityCopyWith<$Res> {
  factory _$$MessageUserSubjoinUnreadEntityImplCopyWith(
          _$MessageUserSubjoinUnreadEntityImpl value,
          $Res Function(_$MessageUserSubjoinUnreadEntityImpl) then) =
      __$$MessageUserSubjoinUnreadEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? uid, String? unreadCount});
}

/// @nodoc
class __$$MessageUserSubjoinUnreadEntityImplCopyWithImpl<$Res>
    extends _$MessageUserSubjoinUnreadEntityCopyWithImpl<$Res,
        _$MessageUserSubjoinUnreadEntityImpl>
    implements _$$MessageUserSubjoinUnreadEntityImplCopyWith<$Res> {
  __$$MessageUserSubjoinUnreadEntityImplCopyWithImpl(
      _$MessageUserSubjoinUnreadEntityImpl _value,
      $Res Function(_$MessageUserSubjoinUnreadEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? unreadCount = freezed,
  }) {
    return _then(_$MessageUserSubjoinUnreadEntityImpl(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      unreadCount: freezed == unreadCount
          ? _value.unreadCount
          : unreadCount // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageUserSubjoinUnreadEntityImpl
    implements _MessageUserSubjoinUnreadEntity {
  const _$MessageUserSubjoinUnreadEntityImpl({this.uid, this.unreadCount});

  factory _$MessageUserSubjoinUnreadEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$MessageUserSubjoinUnreadEntityImplFromJson(json);

  @override
  final String? uid;
  @override
  final String? unreadCount;

  @override
  String toString() {
    return 'MessageUserSubjoinUnreadEntity(uid: $uid, unreadCount: $unreadCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageUserSubjoinUnreadEntityImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.unreadCount, unreadCount) ||
                other.unreadCount == unreadCount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, uid, unreadCount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageUserSubjoinUnreadEntityImplCopyWith<
          _$MessageUserSubjoinUnreadEntityImpl>
      get copyWith => __$$MessageUserSubjoinUnreadEntityImplCopyWithImpl<
          _$MessageUserSubjoinUnreadEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageUserSubjoinUnreadEntityImplToJson(
      this,
    );
  }
}

abstract class _MessageUserSubjoinUnreadEntity
    implements MessageUserSubjoinUnreadEntity {
  const factory _MessageUserSubjoinUnreadEntity(
      {final String? uid,
      final String? unreadCount}) = _$MessageUserSubjoinUnreadEntityImpl;

  factory _MessageUserSubjoinUnreadEntity.fromJson(Map<String, dynamic> json) =
      _$MessageUserSubjoinUnreadEntityImpl.fromJson;

  @override
  String? get uid;
  @override
  String? get unreadCount;
  @override
  @JsonKey(ignore: true)
  _$$MessageUserSubjoinUnreadEntityImplCopyWith<
          _$MessageUserSubjoinUnreadEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
