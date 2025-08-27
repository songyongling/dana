// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room_setting_background_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoomSettingBackgroundEntity _$RoomSettingBackgroundEntityFromJson(
    Map<String, dynamic> json) {
  return _RoomSettingBackgroundEntity.fromJson(json);
}

/// @nodoc
mixin _$RoomSettingBackgroundEntity {
  List<ListElement>? get list => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomSettingBackgroundEntityCopyWith<RoomSettingBackgroundEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomSettingBackgroundEntityCopyWith<$Res> {
  factory $RoomSettingBackgroundEntityCopyWith(
          RoomSettingBackgroundEntity value,
          $Res Function(RoomSettingBackgroundEntity) then) =
      _$RoomSettingBackgroundEntityCopyWithImpl<$Res,
          RoomSettingBackgroundEntity>;
  @useResult
  $Res call({List<ListElement>? list});
}

/// @nodoc
class _$RoomSettingBackgroundEntityCopyWithImpl<$Res,
        $Val extends RoomSettingBackgroundEntity>
    implements $RoomSettingBackgroundEntityCopyWith<$Res> {
  _$RoomSettingBackgroundEntityCopyWithImpl(this._value, this._then);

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
              as List<ListElement>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoomSettingBackgroundEntityImplCopyWith<$Res>
    implements $RoomSettingBackgroundEntityCopyWith<$Res> {
  factory _$$RoomSettingBackgroundEntityImplCopyWith(
          _$RoomSettingBackgroundEntityImpl value,
          $Res Function(_$RoomSettingBackgroundEntityImpl) then) =
      __$$RoomSettingBackgroundEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ListElement>? list});
}

/// @nodoc
class __$$RoomSettingBackgroundEntityImplCopyWithImpl<$Res>
    extends _$RoomSettingBackgroundEntityCopyWithImpl<$Res,
        _$RoomSettingBackgroundEntityImpl>
    implements _$$RoomSettingBackgroundEntityImplCopyWith<$Res> {
  __$$RoomSettingBackgroundEntityImplCopyWithImpl(
      _$RoomSettingBackgroundEntityImpl _value,
      $Res Function(_$RoomSettingBackgroundEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_$RoomSettingBackgroundEntityImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ListElement>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomSettingBackgroundEntityImpl
    implements _RoomSettingBackgroundEntity {
  const _$RoomSettingBackgroundEntityImpl({final List<ListElement>? list})
      : _list = list;

  factory _$RoomSettingBackgroundEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$RoomSettingBackgroundEntityImplFromJson(json);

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
  String toString() {
    return 'RoomSettingBackgroundEntity(list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomSettingBackgroundEntityImpl &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomSettingBackgroundEntityImplCopyWith<_$RoomSettingBackgroundEntityImpl>
      get copyWith => __$$RoomSettingBackgroundEntityImplCopyWithImpl<
          _$RoomSettingBackgroundEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomSettingBackgroundEntityImplToJson(
      this,
    );
  }
}

abstract class _RoomSettingBackgroundEntity
    implements RoomSettingBackgroundEntity {
  const factory _RoomSettingBackgroundEntity({final List<ListElement>? list}) =
      _$RoomSettingBackgroundEntityImpl;

  factory _RoomSettingBackgroundEntity.fromJson(Map<String, dynamic> json) =
      _$RoomSettingBackgroundEntityImpl.fromJson;

  @override
  List<ListElement>? get list;
  @override
  @JsonKey(ignore: true)
  _$$RoomSettingBackgroundEntityImplCopyWith<_$RoomSettingBackgroundEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ListElement _$ListElementFromJson(Map<String, dynamic> json) {
  return _ListElement.fromJson(json);
}

/// @nodoc
mixin _$ListElement {
  String? get background => throw _privateConstructorUsedError;
  String? get use => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ListElementCopyWith<ListElement> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListElementCopyWith<$Res> {
  factory $ListElementCopyWith(
          ListElement value, $Res Function(ListElement) then) =
      _$ListElementCopyWithImpl<$Res, ListElement>;
  @useResult
  $Res call({String? background, String? use});
}

/// @nodoc
class _$ListElementCopyWithImpl<$Res, $Val extends ListElement>
    implements $ListElementCopyWith<$Res> {
  _$ListElementCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? background = freezed,
    Object? use = freezed,
  }) {
    return _then(_value.copyWith(
      background: freezed == background
          ? _value.background
          : background // ignore: cast_nullable_to_non_nullable
              as String?,
      use: freezed == use
          ? _value.use
          : use // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListElementImplCopyWith<$Res>
    implements $ListElementCopyWith<$Res> {
  factory _$$ListElementImplCopyWith(
          _$ListElementImpl value, $Res Function(_$ListElementImpl) then) =
      __$$ListElementImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? background, String? use});
}

/// @nodoc
class __$$ListElementImplCopyWithImpl<$Res>
    extends _$ListElementCopyWithImpl<$Res, _$ListElementImpl>
    implements _$$ListElementImplCopyWith<$Res> {
  __$$ListElementImplCopyWithImpl(
      _$ListElementImpl _value, $Res Function(_$ListElementImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? background = freezed,
    Object? use = freezed,
  }) {
    return _then(_$ListElementImpl(
      background: freezed == background
          ? _value.background
          : background // ignore: cast_nullable_to_non_nullable
              as String?,
      use: freezed == use
          ? _value.use
          : use // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListElementImpl implements _ListElement {
  const _$ListElementImpl({this.background, this.use});

  factory _$ListElementImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListElementImplFromJson(json);

  @override
  final String? background;
  @override
  final String? use;

  @override
  String toString() {
    return 'ListElement(background: $background, use: $use)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListElementImpl &&
            (identical(other.background, background) ||
                other.background == background) &&
            (identical(other.use, use) || other.use == use));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, background, use);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ListElementImplCopyWith<_$ListElementImpl> get copyWith =>
      __$$ListElementImplCopyWithImpl<_$ListElementImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListElementImplToJson(
      this,
    );
  }
}

abstract class _ListElement implements ListElement {
  const factory _ListElement({final String? background, final String? use}) =
      _$ListElementImpl;

  factory _ListElement.fromJson(Map<String, dynamic> json) =
      _$ListElementImpl.fromJson;

  @override
  String? get background;
  @override
  String? get use;
  @override
  @JsonKey(ignore: true)
  _$$ListElementImplCopyWith<_$ListElementImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
