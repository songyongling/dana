// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_chat_shortcut_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MessageChatShortcutEntity _$MessageChatShortcutEntityFromJson(
    Map<String, dynamic> json) {
  return _MessageChatShortcutEntity.fromJson(json);
}

/// @nodoc
mixin _$MessageChatShortcutEntity {
  String? get id => throw _privateConstructorUsedError;
  String? get msg => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MessageChatShortcutEntityCopyWith<MessageChatShortcutEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageChatShortcutEntityCopyWith<$Res> {
  factory $MessageChatShortcutEntityCopyWith(MessageChatShortcutEntity value,
          $Res Function(MessageChatShortcutEntity) then) =
      _$MessageChatShortcutEntityCopyWithImpl<$Res, MessageChatShortcutEntity>;
  @useResult
  $Res call({String? id, String? msg});
}

/// @nodoc
class _$MessageChatShortcutEntityCopyWithImpl<$Res,
        $Val extends MessageChatShortcutEntity>
    implements $MessageChatShortcutEntityCopyWith<$Res> {
  _$MessageChatShortcutEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? msg = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      msg: freezed == msg
          ? _value.msg
          : msg // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MessageChatShortcutEntityImplCopyWith<$Res>
    implements $MessageChatShortcutEntityCopyWith<$Res> {
  factory _$$MessageChatShortcutEntityImplCopyWith(
          _$MessageChatShortcutEntityImpl value,
          $Res Function(_$MessageChatShortcutEntityImpl) then) =
      __$$MessageChatShortcutEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? id, String? msg});
}

/// @nodoc
class __$$MessageChatShortcutEntityImplCopyWithImpl<$Res>
    extends _$MessageChatShortcutEntityCopyWithImpl<$Res,
        _$MessageChatShortcutEntityImpl>
    implements _$$MessageChatShortcutEntityImplCopyWith<$Res> {
  __$$MessageChatShortcutEntityImplCopyWithImpl(
      _$MessageChatShortcutEntityImpl _value,
      $Res Function(_$MessageChatShortcutEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? msg = freezed,
  }) {
    return _then(_$MessageChatShortcutEntityImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      msg: freezed == msg
          ? _value.msg
          : msg // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageChatShortcutEntityImpl implements _MessageChatShortcutEntity {
  const _$MessageChatShortcutEntityImpl({this.id, this.msg});

  factory _$MessageChatShortcutEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageChatShortcutEntityImplFromJson(json);

  @override
  final String? id;
  @override
  final String? msg;

  @override
  String toString() {
    return 'MessageChatShortcutEntity(id: $id, msg: $msg)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageChatShortcutEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.msg, msg) || other.msg == msg));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, msg);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageChatShortcutEntityImplCopyWith<_$MessageChatShortcutEntityImpl>
      get copyWith => __$$MessageChatShortcutEntityImplCopyWithImpl<
          _$MessageChatShortcutEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageChatShortcutEntityImplToJson(
      this,
    );
  }
}

abstract class _MessageChatShortcutEntity implements MessageChatShortcutEntity {
  const factory _MessageChatShortcutEntity(
      {final String? id, final String? msg}) = _$MessageChatShortcutEntityImpl;

  factory _MessageChatShortcutEntity.fromJson(Map<String, dynamic> json) =
      _$MessageChatShortcutEntityImpl.fromJson;

  @override
  String? get id;
  @override
  String? get msg;
  @override
  @JsonKey(ignore: true)
  _$$MessageChatShortcutEntityImplCopyWith<_$MessageChatShortcutEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
