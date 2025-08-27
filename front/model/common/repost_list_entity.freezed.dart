// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'repost_list_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RepostListEntity _$RepostListEntityFromJson(Map<String, dynamic> json) {
  return _RepostListEntity.fromJson(json);
}

/// @nodoc
mixin _$RepostListEntity {
  List<String>? get list => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RepostListEntityCopyWith<RepostListEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RepostListEntityCopyWith<$Res> {
  factory $RepostListEntityCopyWith(
          RepostListEntity value, $Res Function(RepostListEntity) then) =
      _$RepostListEntityCopyWithImpl<$Res, RepostListEntity>;
  @useResult
  $Res call({List<String>? list});
}

/// @nodoc
class _$RepostListEntityCopyWithImpl<$Res, $Val extends RepostListEntity>
    implements $RepostListEntityCopyWith<$Res> {
  _$RepostListEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_value.copyWith(
      list: freezed == list
          ? _value.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RepostListEntityImplCopyWith<$Res>
    implements $RepostListEntityCopyWith<$Res> {
  factory _$$RepostListEntityImplCopyWith(_$RepostListEntityImpl value,
          $Res Function(_$RepostListEntityImpl) then) =
      __$$RepostListEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<String>? list});
}

/// @nodoc
class __$$RepostListEntityImplCopyWithImpl<$Res>
    extends _$RepostListEntityCopyWithImpl<$Res, _$RepostListEntityImpl>
    implements _$$RepostListEntityImplCopyWith<$Res> {
  __$$RepostListEntityImplCopyWithImpl(_$RepostListEntityImpl _value,
      $Res Function(_$RepostListEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_$RepostListEntityImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RepostListEntityImpl implements _RepostListEntity {
  const _$RepostListEntityImpl({final List<String>? list}) : _list = list;

  factory _$RepostListEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$RepostListEntityImplFromJson(json);

  final List<String>? _list;
  @override
  List<String>? get list {
    final value = _list;
    if (value == null) return null;
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'RepostListEntity(list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RepostListEntityImpl &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RepostListEntityImplCopyWith<_$RepostListEntityImpl> get copyWith =>
      __$$RepostListEntityImplCopyWithImpl<_$RepostListEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RepostListEntityImplToJson(
      this,
    );
  }
}

abstract class _RepostListEntity implements RepostListEntity {
  const factory _RepostListEntity({final List<String>? list}) =
      _$RepostListEntityImpl;

  factory _RepostListEntity.fromJson(Map<String, dynamic> json) =
      _$RepostListEntityImpl.fromJson;

  @override
  List<String>? get list;
  @override
  @JsonKey(ignore: true)
  _$$RepostListEntityImplCopyWith<_$RepostListEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
