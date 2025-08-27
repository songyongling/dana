// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room_g_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoomGEntity _$RoomGEntityFromJson(Map<String, dynamic> json) {
  return _RoomGEntity.fromJson(json);
}

/// @nodoc
mixin _$RoomGEntity {
  List<GameList>? get gameList => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomGEntityCopyWith<RoomGEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomGEntityCopyWith<$Res> {
  factory $RoomGEntityCopyWith(
          RoomGEntity value, $Res Function(RoomGEntity) then) =
      _$RoomGEntityCopyWithImpl<$Res, RoomGEntity>;
  @useResult
  $Res call({List<GameList>? gameList});
}

/// @nodoc
class _$RoomGEntityCopyWithImpl<$Res, $Val extends RoomGEntity>
    implements $RoomGEntityCopyWith<$Res> {
  _$RoomGEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? gameList = freezed,
  }) {
    return _then(_value.copyWith(
      gameList: freezed == gameList
          ? _value.gameList
          : gameList // ignore: cast_nullable_to_non_nullable
              as List<GameList>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoomGEntityImplCopyWith<$Res>
    implements $RoomGEntityCopyWith<$Res> {
  factory _$$RoomGEntityImplCopyWith(
          _$RoomGEntityImpl value, $Res Function(_$RoomGEntityImpl) then) =
      __$$RoomGEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<GameList>? gameList});
}

/// @nodoc
class __$$RoomGEntityImplCopyWithImpl<$Res>
    extends _$RoomGEntityCopyWithImpl<$Res, _$RoomGEntityImpl>
    implements _$$RoomGEntityImplCopyWith<$Res> {
  __$$RoomGEntityImplCopyWithImpl(
      _$RoomGEntityImpl _value, $Res Function(_$RoomGEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? gameList = freezed,
  }) {
    return _then(_$RoomGEntityImpl(
      gameList: freezed == gameList
          ? _value._gameList
          : gameList // ignore: cast_nullable_to_non_nullable
              as List<GameList>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomGEntityImpl implements _RoomGEntity {
  const _$RoomGEntityImpl({final List<GameList>? gameList})
      : _gameList = gameList;

  factory _$RoomGEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomGEntityImplFromJson(json);

  final List<GameList>? _gameList;
  @override
  List<GameList>? get gameList {
    final value = _gameList;
    if (value == null) return null;
    if (_gameList is EqualUnmodifiableListView) return _gameList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'RoomGEntity(gameList: $gameList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomGEntityImpl &&
            const DeepCollectionEquality().equals(other._gameList, _gameList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_gameList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomGEntityImplCopyWith<_$RoomGEntityImpl> get copyWith =>
      __$$RoomGEntityImplCopyWithImpl<_$RoomGEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomGEntityImplToJson(
      this,
    );
  }
}

abstract class _RoomGEntity implements RoomGEntity {
  const factory _RoomGEntity({final List<GameList>? gameList}) =
      _$RoomGEntityImpl;

  factory _RoomGEntity.fromJson(Map<String, dynamic> json) =
      _$RoomGEntityImpl.fromJson;

  @override
  List<GameList>? get gameList;
  @override
  @JsonKey(ignore: true)
  _$$RoomGEntityImplCopyWith<_$RoomGEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GameList _$GameListFromJson(Map<String, dynamic> json) {
  return _GameList.fromJson(json);
}

/// @nodoc
mixin _$GameList {
  String? get title => throw _privateConstructorUsedError;
  String? get img => throw _privateConstructorUsedError;
  String? get h5 => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GameListCopyWith<GameList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameListCopyWith<$Res> {
  factory $GameListCopyWith(GameList value, $Res Function(GameList) then) =
      _$GameListCopyWithImpl<$Res, GameList>;
  @useResult
  $Res call({String? title, String? img, String? h5});
}

/// @nodoc
class _$GameListCopyWithImpl<$Res, $Val extends GameList>
    implements $GameListCopyWith<$Res> {
  _$GameListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? img = freezed,
    Object? h5 = freezed,
  }) {
    return _then(_value.copyWith(
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      h5: freezed == h5
          ? _value.h5
          : h5 // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GameListImplCopyWith<$Res>
    implements $GameListCopyWith<$Res> {
  factory _$$GameListImplCopyWith(
          _$GameListImpl value, $Res Function(_$GameListImpl) then) =
      __$$GameListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? title, String? img, String? h5});
}

/// @nodoc
class __$$GameListImplCopyWithImpl<$Res>
    extends _$GameListCopyWithImpl<$Res, _$GameListImpl>
    implements _$$GameListImplCopyWith<$Res> {
  __$$GameListImplCopyWithImpl(
      _$GameListImpl _value, $Res Function(_$GameListImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? img = freezed,
    Object? h5 = freezed,
  }) {
    return _then(_$GameListImpl(
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      h5: freezed == h5
          ? _value.h5
          : h5 // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GameListImpl implements _GameList {
  const _$GameListImpl({this.title, this.img, this.h5});

  factory _$GameListImpl.fromJson(Map<String, dynamic> json) =>
      _$$GameListImplFromJson(json);

  @override
  final String? title;
  @override
  final String? img;
  @override
  final String? h5;

  @override
  String toString() {
    return 'GameList(title: $title, img: $img, h5: $h5)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameListImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.img, img) || other.img == img) &&
            (identical(other.h5, h5) || other.h5 == h5));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, title, img, h5);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GameListImplCopyWith<_$GameListImpl> get copyWith =>
      __$$GameListImplCopyWithImpl<_$GameListImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GameListImplToJson(
      this,
    );
  }
}

abstract class _GameList implements GameList {
  const factory _GameList(
      {final String? title,
      final String? img,
      final String? h5}) = _$GameListImpl;

  factory _GameList.fromJson(Map<String, dynamic> json) =
      _$GameListImpl.fromJson;

  @override
  String? get title;
  @override
  String? get img;
  @override
  String? get h5;
  @override
  @JsonKey(ignore: true)
  _$$GameListImplCopyWith<_$GameListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
