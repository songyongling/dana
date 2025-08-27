// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rooms_tag_list_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoomsTagListEntity _$RoomsTagListEntityFromJson(Map<String, dynamic> json) {
  return _RoomsTagListEntity.fromJson(json);
}

/// @nodoc
mixin _$RoomsTagListEntity {
  List<ListTag>? get list => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomsTagListEntityCopyWith<RoomsTagListEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomsTagListEntityCopyWith<$Res> {
  factory $RoomsTagListEntityCopyWith(
          RoomsTagListEntity value, $Res Function(RoomsTagListEntity) then) =
      _$RoomsTagListEntityCopyWithImpl<$Res, RoomsTagListEntity>;
  @useResult
  $Res call({List<ListTag>? list});
}

/// @nodoc
class _$RoomsTagListEntityCopyWithImpl<$Res, $Val extends RoomsTagListEntity>
    implements $RoomsTagListEntityCopyWith<$Res> {
  _$RoomsTagListEntityCopyWithImpl(this._value, this._then);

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
              as List<ListTag>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoomsTagListEntityImplCopyWith<$Res>
    implements $RoomsTagListEntityCopyWith<$Res> {
  factory _$$RoomsTagListEntityImplCopyWith(_$RoomsTagListEntityImpl value,
          $Res Function(_$RoomsTagListEntityImpl) then) =
      __$$RoomsTagListEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ListTag>? list});
}

/// @nodoc
class __$$RoomsTagListEntityImplCopyWithImpl<$Res>
    extends _$RoomsTagListEntityCopyWithImpl<$Res, _$RoomsTagListEntityImpl>
    implements _$$RoomsTagListEntityImplCopyWith<$Res> {
  __$$RoomsTagListEntityImplCopyWithImpl(_$RoomsTagListEntityImpl _value,
      $Res Function(_$RoomsTagListEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_$RoomsTagListEntityImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ListTag>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomsTagListEntityImpl implements _RoomsTagListEntity {
  const _$RoomsTagListEntityImpl({final List<ListTag>? list}) : _list = list;

  factory _$RoomsTagListEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomsTagListEntityImplFromJson(json);

  final List<ListTag>? _list;
  @override
  List<ListTag>? get list {
    final value = _list;
    if (value == null) return null;
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'RoomsTagListEntity(list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomsTagListEntityImpl &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomsTagListEntityImplCopyWith<_$RoomsTagListEntityImpl> get copyWith =>
      __$$RoomsTagListEntityImplCopyWithImpl<_$RoomsTagListEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomsTagListEntityImplToJson(
      this,
    );
  }
}

abstract class _RoomsTagListEntity implements RoomsTagListEntity {
  const factory _RoomsTagListEntity({final List<ListTag>? list}) =
      _$RoomsTagListEntityImpl;

  factory _RoomsTagListEntity.fromJson(Map<String, dynamic> json) =
      _$RoomsTagListEntityImpl.fromJson;

  @override
  List<ListTag>? get list;
  @override
  @JsonKey(ignore: true)
  _$$RoomsTagListEntityImplCopyWith<_$RoomsTagListEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ListTag _$ListTagFromJson(Map<String, dynamic> json) {
  return _ListTag.fromJson(json);
}

/// @nodoc
mixin _$ListTag {
  String? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get pic => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  String? get picSmall => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ListTagCopyWith<ListTag> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListTagCopyWith<$Res> {
  factory $ListTagCopyWith(ListTag value, $Res Function(ListTag) then) =
      _$ListTagCopyWithImpl<$Res, ListTag>;
  @useResult
  $Res call(
      {String? id, String? name, String? pic, String? color, String? picSmall});
}

/// @nodoc
class _$ListTagCopyWithImpl<$Res, $Val extends ListTag>
    implements $ListTagCopyWith<$Res> {
  _$ListTagCopyWithImpl(this._value, this._then);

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
    Object? color = freezed,
    Object? picSmall = freezed,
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
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      picSmall: freezed == picSmall
          ? _value.picSmall
          : picSmall // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListTagImplCopyWith<$Res> implements $ListTagCopyWith<$Res> {
  factory _$$ListTagImplCopyWith(
          _$ListTagImpl value, $Res Function(_$ListTagImpl) then) =
      __$$ListTagImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id, String? name, String? pic, String? color, String? picSmall});
}

/// @nodoc
class __$$ListTagImplCopyWithImpl<$Res>
    extends _$ListTagCopyWithImpl<$Res, _$ListTagImpl>
    implements _$$ListTagImplCopyWith<$Res> {
  __$$ListTagImplCopyWithImpl(
      _$ListTagImpl _value, $Res Function(_$ListTagImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? pic = freezed,
    Object? color = freezed,
    Object? picSmall = freezed,
  }) {
    return _then(_$ListTagImpl(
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
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      picSmall: freezed == picSmall
          ? _value.picSmall
          : picSmall // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListTagImpl implements _ListTag {
  const _$ListTagImpl(
      {this.id, this.name, this.pic, this.color, this.picSmall});

  factory _$ListTagImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListTagImplFromJson(json);

  @override
  final String? id;
  @override
  final String? name;
  @override
  final String? pic;
  @override
  final String? color;
  @override
  final String? picSmall;

  @override
  String toString() {
    return 'ListTag(id: $id, name: $name, pic: $pic, color: $color, picSmall: $picSmall)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListTagImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.pic, pic) || other.pic == pic) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.picSmall, picSmall) ||
                other.picSmall == picSmall));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, pic, color, picSmall);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ListTagImplCopyWith<_$ListTagImpl> get copyWith =>
      __$$ListTagImplCopyWithImpl<_$ListTagImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListTagImplToJson(
      this,
    );
  }
}

abstract class _ListTag implements ListTag {
  const factory _ListTag(
      {final String? id,
      final String? name,
      final String? pic,
      final String? color,
      final String? picSmall}) = _$ListTagImpl;

  factory _ListTag.fromJson(Map<String, dynamic> json) = _$ListTagImpl.fromJson;

  @override
  String? get id;
  @override
  String? get name;
  @override
  String? get pic;
  @override
  String? get color;
  @override
  String? get picSmall;
  @override
  @JsonKey(ignore: true)
  _$$ListTagImplCopyWith<_$ListTagImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
