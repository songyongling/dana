// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tip_message_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TipMessageEntity _$TipMessageEntityFromJson(Map<String, dynamic> json) {
  return _TipMessageEntity.fromJson(json);
}

/// @nodoc
mixin _$TipMessageEntity {
  String? get msg => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TipMessageEntityCopyWith<TipMessageEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TipMessageEntityCopyWith<$Res> {
  factory $TipMessageEntityCopyWith(
          TipMessageEntity value, $Res Function(TipMessageEntity) then) =
      _$TipMessageEntityCopyWithImpl<$Res, TipMessageEntity>;
  @useResult
  $Res call({String? msg});
}

/// @nodoc
class _$TipMessageEntityCopyWithImpl<$Res, $Val extends TipMessageEntity>
    implements $TipMessageEntityCopyWith<$Res> {
  _$TipMessageEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? msg = freezed,
  }) {
    return _then(_value.copyWith(
      msg: freezed == msg
          ? _value.msg
          : msg // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TipMessageEntityImplCopyWith<$Res>
    implements $TipMessageEntityCopyWith<$Res> {
  factory _$$TipMessageEntityImplCopyWith(_$TipMessageEntityImpl value,
          $Res Function(_$TipMessageEntityImpl) then) =
      __$$TipMessageEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? msg});
}

/// @nodoc
class __$$TipMessageEntityImplCopyWithImpl<$Res>
    extends _$TipMessageEntityCopyWithImpl<$Res, _$TipMessageEntityImpl>
    implements _$$TipMessageEntityImplCopyWith<$Res> {
  __$$TipMessageEntityImplCopyWithImpl(_$TipMessageEntityImpl _value,
      $Res Function(_$TipMessageEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? msg = freezed,
  }) {
    return _then(_$TipMessageEntityImpl(
      msg: freezed == msg
          ? _value.msg
          : msg // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TipMessageEntityImpl implements _TipMessageEntity {
  const _$TipMessageEntityImpl({this.msg});

  factory _$TipMessageEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$TipMessageEntityImplFromJson(json);

  @override
  final String? msg;

  @override
  String toString() {
    return 'TipMessageEntity(msg: $msg)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TipMessageEntityImpl &&
            (identical(other.msg, msg) || other.msg == msg));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, msg);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TipMessageEntityImplCopyWith<_$TipMessageEntityImpl> get copyWith =>
      __$$TipMessageEntityImplCopyWithImpl<_$TipMessageEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TipMessageEntityImplToJson(
      this,
    );
  }
}

abstract class _TipMessageEntity implements TipMessageEntity {
  const factory _TipMessageEntity({final String? msg}) = _$TipMessageEntityImpl;

  factory _TipMessageEntity.fromJson(Map<String, dynamic> json) =
      _$TipMessageEntityImpl.fromJson;

  @override
  String? get msg;
  @override
  @JsonKey(ignore: true)
  _$$TipMessageEntityImplCopyWith<_$TipMessageEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
