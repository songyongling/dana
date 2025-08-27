// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room_online_list_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoomOnlineListEntity _$RoomOnlineListEntityFromJson(Map<String, dynamic> json) {
  return _RoomOnlineListEntity.fromJson(json);
}

/// @nodoc
mixin _$RoomOnlineListEntity {
  List<ListElement>? get list => throw _privateConstructorUsedError;
  String? get score => throw _privateConstructorUsedError;
  int? get num => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomOnlineListEntityCopyWith<RoomOnlineListEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomOnlineListEntityCopyWith<$Res> {
  factory $RoomOnlineListEntityCopyWith(RoomOnlineListEntity value,
          $Res Function(RoomOnlineListEntity) then) =
      _$RoomOnlineListEntityCopyWithImpl<$Res, RoomOnlineListEntity>;
  @useResult
  $Res call({List<ListElement>? list, String? score, int? num});
}

/// @nodoc
class _$RoomOnlineListEntityCopyWithImpl<$Res,
        $Val extends RoomOnlineListEntity>
    implements $RoomOnlineListEntityCopyWith<$Res> {
  _$RoomOnlineListEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? score = freezed,
    Object? num = freezed,
  }) {
    return _then(_value.copyWith(
      list: freezed == list
          ? _value.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ListElement>?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as String?,
      num: freezed == num
          ? _value.num
          : num // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoomOnlineListEntityImplCopyWith<$Res>
    implements $RoomOnlineListEntityCopyWith<$Res> {
  factory _$$RoomOnlineListEntityImplCopyWith(_$RoomOnlineListEntityImpl value,
          $Res Function(_$RoomOnlineListEntityImpl) then) =
      __$$RoomOnlineListEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ListElement>? list, String? score, int? num});
}

/// @nodoc
class __$$RoomOnlineListEntityImplCopyWithImpl<$Res>
    extends _$RoomOnlineListEntityCopyWithImpl<$Res, _$RoomOnlineListEntityImpl>
    implements _$$RoomOnlineListEntityImplCopyWith<$Res> {
  __$$RoomOnlineListEntityImplCopyWithImpl(_$RoomOnlineListEntityImpl _value,
      $Res Function(_$RoomOnlineListEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? score = freezed,
    Object? num = freezed,
  }) {
    return _then(_$RoomOnlineListEntityImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ListElement>?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as String?,
      num: freezed == num
          ? _value.num
          : num // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomOnlineListEntityImpl implements _RoomOnlineListEntity {
  const _$RoomOnlineListEntityImpl(
      {final List<ListElement>? list, this.score, this.num})
      : _list = list;

  factory _$RoomOnlineListEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomOnlineListEntityImplFromJson(json);

  final List<ListElement>? _list;
  @override
  List<ListElement>? get list {
    final value = _list;
    if (value == null) return null;
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? score;
  @override
  final int? num;

  @override
  String toString() {
    return 'RoomOnlineListEntity(list: $list, score: $score, num: $num)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomOnlineListEntityImpl &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.num, num) || other.num == num));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_list), score, num);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomOnlineListEntityImplCopyWith<_$RoomOnlineListEntityImpl>
      get copyWith =>
          __$$RoomOnlineListEntityImplCopyWithImpl<_$RoomOnlineListEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomOnlineListEntityImplToJson(
      this,
    );
  }
}

abstract class _RoomOnlineListEntity implements RoomOnlineListEntity {
  const factory _RoomOnlineListEntity(
      {final List<ListElement>? list,
      final String? score,
      final int? num}) = _$RoomOnlineListEntityImpl;

  factory _RoomOnlineListEntity.fromJson(Map<String, dynamic> json) =
      _$RoomOnlineListEntityImpl.fromJson;

  @override
  List<ListElement>? get list;
  @override
  String? get score;
  @override
  int? get num;
  @override
  @JsonKey(ignore: true)
  _$$RoomOnlineListEntityImplCopyWith<_$RoomOnlineListEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
