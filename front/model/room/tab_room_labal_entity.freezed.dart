// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tab_room_labal_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TabRoomLabalEntity _$TabRoomLabalEntityFromJson(Map<String, dynamic> json) {
  return _TabRoomLabalEntity.fromJson(json);
}

/// @nodoc
mixin _$TabRoomLabalEntity {
  List<TabRoomLabalListEntity>? get list => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TabRoomLabalEntityCopyWith<TabRoomLabalEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TabRoomLabalEntityCopyWith<$Res> {
  factory $TabRoomLabalEntityCopyWith(
          TabRoomLabalEntity value, $Res Function(TabRoomLabalEntity) then) =
      _$TabRoomLabalEntityCopyWithImpl<$Res, TabRoomLabalEntity>;
  @useResult
  $Res call({List<TabRoomLabalListEntity>? list});
}

/// @nodoc
class _$TabRoomLabalEntityCopyWithImpl<$Res, $Val extends TabRoomLabalEntity>
    implements $TabRoomLabalEntityCopyWith<$Res> {
  _$TabRoomLabalEntityCopyWithImpl(this._value, this._then);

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
              as List<TabRoomLabalListEntity>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TabRoomLabalEntityImplCopyWith<$Res>
    implements $TabRoomLabalEntityCopyWith<$Res> {
  factory _$$TabRoomLabalEntityImplCopyWith(_$TabRoomLabalEntityImpl value,
          $Res Function(_$TabRoomLabalEntityImpl) then) =
      __$$TabRoomLabalEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<TabRoomLabalListEntity>? list});
}

/// @nodoc
class __$$TabRoomLabalEntityImplCopyWithImpl<$Res>
    extends _$TabRoomLabalEntityCopyWithImpl<$Res, _$TabRoomLabalEntityImpl>
    implements _$$TabRoomLabalEntityImplCopyWith<$Res> {
  __$$TabRoomLabalEntityImplCopyWithImpl(_$TabRoomLabalEntityImpl _value,
      $Res Function(_$TabRoomLabalEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_$TabRoomLabalEntityImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<TabRoomLabalListEntity>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TabRoomLabalEntityImpl implements _TabRoomLabalEntity {
  const _$TabRoomLabalEntityImpl({final List<TabRoomLabalListEntity>? list})
      : _list = list;

  factory _$TabRoomLabalEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$TabRoomLabalEntityImplFromJson(json);

  final List<TabRoomLabalListEntity>? _list;
  @override
  List<TabRoomLabalListEntity>? get list {
    final value = _list;
    if (value == null) return null;
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'TabRoomLabalEntity(list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TabRoomLabalEntityImpl &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TabRoomLabalEntityImplCopyWith<_$TabRoomLabalEntityImpl> get copyWith =>
      __$$TabRoomLabalEntityImplCopyWithImpl<_$TabRoomLabalEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TabRoomLabalEntityImplToJson(
      this,
    );
  }
}

abstract class _TabRoomLabalEntity implements TabRoomLabalEntity {
  const factory _TabRoomLabalEntity(
      {final List<TabRoomLabalListEntity>? list}) = _$TabRoomLabalEntityImpl;

  factory _TabRoomLabalEntity.fromJson(Map<String, dynamic> json) =
      _$TabRoomLabalEntityImpl.fromJson;

  @override
  List<TabRoomLabalListEntity>? get list;
  @override
  @JsonKey(ignore: true)
  _$$TabRoomLabalEntityImplCopyWith<_$TabRoomLabalEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TabRoomLabalListEntity _$TabRoomLabalListEntityFromJson(
    Map<String, dynamic> json) {
  return _TabRoomLabalListEntity.fromJson(json);
}

/// @nodoc
mixin _$TabRoomLabalListEntity {
  String? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get pic => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TabRoomLabalListEntityCopyWith<TabRoomLabalListEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TabRoomLabalListEntityCopyWith<$Res> {
  factory $TabRoomLabalListEntityCopyWith(TabRoomLabalListEntity value,
          $Res Function(TabRoomLabalListEntity) then) =
      _$TabRoomLabalListEntityCopyWithImpl<$Res, TabRoomLabalListEntity>;
  @useResult
  $Res call({String? id, String? name, String? pic});
}

/// @nodoc
class _$TabRoomLabalListEntityCopyWithImpl<$Res,
        $Val extends TabRoomLabalListEntity>
    implements $TabRoomLabalListEntityCopyWith<$Res> {
  _$TabRoomLabalListEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? pic = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      pic: freezed == pic
          ? _value.pic
          : pic // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TabRoomLabalListEntityImplCopyWith<$Res>
    implements $TabRoomLabalListEntityCopyWith<$Res> {
  factory _$$TabRoomLabalListEntityImplCopyWith(
          _$TabRoomLabalListEntityImpl value,
          $Res Function(_$TabRoomLabalListEntityImpl) then) =
      __$$TabRoomLabalListEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? id, String? name, String? pic});
}

/// @nodoc
class __$$TabRoomLabalListEntityImplCopyWithImpl<$Res>
    extends _$TabRoomLabalListEntityCopyWithImpl<$Res,
        _$TabRoomLabalListEntityImpl>
    implements _$$TabRoomLabalListEntityImplCopyWith<$Res> {
  __$$TabRoomLabalListEntityImplCopyWithImpl(
      _$TabRoomLabalListEntityImpl _value,
      $Res Function(_$TabRoomLabalListEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? pic = freezed,
  }) {
    return _then(_$TabRoomLabalListEntityImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      pic: freezed == pic
          ? _value.pic
          : pic // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TabRoomLabalListEntityImpl implements _TabRoomLabalListEntity {
  const _$TabRoomLabalListEntityImpl({this.id, this.name, this.pic});

  factory _$TabRoomLabalListEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$TabRoomLabalListEntityImplFromJson(json);

  @override
  final String? id;
  @override
  final String? name;
  @override
  final String? pic;

  @override
  String toString() {
    return 'TabRoomLabalListEntity(id: $id, name: $name, pic: $pic)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TabRoomLabalListEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.pic, pic) || other.pic == pic));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, pic);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TabRoomLabalListEntityImplCopyWith<_$TabRoomLabalListEntityImpl>
      get copyWith => __$$TabRoomLabalListEntityImplCopyWithImpl<
          _$TabRoomLabalListEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TabRoomLabalListEntityImplToJson(
      this,
    );
  }
}

abstract class _TabRoomLabalListEntity implements TabRoomLabalListEntity {
  const factory _TabRoomLabalListEntity(
      {final String? id,
      final String? name,
      final String? pic}) = _$TabRoomLabalListEntityImpl;

  factory _TabRoomLabalListEntity.fromJson(Map<String, dynamic> json) =
      _$TabRoomLabalListEntityImpl.fromJson;

  @override
  String? get id;
  @override
  String? get name;
  @override
  String? get pic;
  @override
  @JsonKey(ignore: true)
  _$$TabRoomLabalListEntityImplCopyWith<_$TabRoomLabalListEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
