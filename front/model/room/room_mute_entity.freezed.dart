// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room_mute_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoomMuteEntity _$RoomMuteEntityFromJson(Map<String, dynamic> json) {
  return _RoomMuteEntity.fromJson(json);
}

/// @nodoc
mixin _$RoomMuteEntity {
  List<ListElement>? get list => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomMuteEntityCopyWith<RoomMuteEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomMuteEntityCopyWith<$Res> {
  factory $RoomMuteEntityCopyWith(
          RoomMuteEntity value, $Res Function(RoomMuteEntity) then) =
      _$RoomMuteEntityCopyWithImpl<$Res, RoomMuteEntity>;
  @useResult
  $Res call({List<ListElement>? list});
}

/// @nodoc
class _$RoomMuteEntityCopyWithImpl<$Res, $Val extends RoomMuteEntity>
    implements $RoomMuteEntityCopyWith<$Res> {
  _$RoomMuteEntityCopyWithImpl(this._value, this._then);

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
abstract class _$$RoomMuteEntityImplCopyWith<$Res>
    implements $RoomMuteEntityCopyWith<$Res> {
  factory _$$RoomMuteEntityImplCopyWith(_$RoomMuteEntityImpl value,
          $Res Function(_$RoomMuteEntityImpl) then) =
      __$$RoomMuteEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ListElement>? list});
}

/// @nodoc
class __$$RoomMuteEntityImplCopyWithImpl<$Res>
    extends _$RoomMuteEntityCopyWithImpl<$Res, _$RoomMuteEntityImpl>
    implements _$$RoomMuteEntityImplCopyWith<$Res> {
  __$$RoomMuteEntityImplCopyWithImpl(
      _$RoomMuteEntityImpl _value, $Res Function(_$RoomMuteEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_$RoomMuteEntityImpl(
      list: freezed == list
          ? _value.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ListElement>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomMuteEntityImpl implements _RoomMuteEntity {
  const _$RoomMuteEntityImpl({this.list});

  factory _$RoomMuteEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomMuteEntityImplFromJson(json);

  @override
  final List<ListElement>? list;

  @override
  String toString() {
    return 'RoomMuteEntity(list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomMuteEntityImpl &&
            const DeepCollectionEquality().equals(other.list, list));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomMuteEntityImplCopyWith<_$RoomMuteEntityImpl> get copyWith =>
      __$$RoomMuteEntityImplCopyWithImpl<_$RoomMuteEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomMuteEntityImplToJson(
      this,
    );
  }
}

abstract class _RoomMuteEntity implements RoomMuteEntity {
  const factory _RoomMuteEntity({final List<ListElement>? list}) =
      _$RoomMuteEntityImpl;

  factory _RoomMuteEntity.fromJson(Map<String, dynamic> json) =
      _$RoomMuteEntityImpl.fromJson;

  @override
  List<ListElement>? get list;
  @override
  @JsonKey(ignore: true)
  _$$RoomMuteEntityImplCopyWith<_$RoomMuteEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ListElement _$ListElementFromJson(Map<String, dynamic> json) {
  return _ListElement.fromJson(json);
}

/// @nodoc
mixin _$ListElement {
  String? get uid => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  String? get sex => throw _privateConstructorUsedError;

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
  $Res call({String? uid, String? nickname, String? avatar, String? sex});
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
    Object? uid = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? sex = freezed,
  }) {
    return _then(_value.copyWith(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: freezed == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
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
  $Res call({String? uid, String? nickname, String? avatar, String? sex});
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
    Object? uid = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? sex = freezed,
  }) {
    return _then(_$ListElementImpl(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: freezed == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListElementImpl implements _ListElement {
  const _$ListElementImpl({this.uid, this.nickname, this.avatar, this.sex});

  factory _$ListElementImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListElementImplFromJson(json);

  @override
  final String? uid;
  @override
  final String? nickname;
  @override
  final String? avatar;
  @override
  final String? sex;

  @override
  String toString() {
    return 'ListElement(uid: $uid, nickname: $nickname, avatar: $avatar, sex: $sex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListElementImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.sex, sex) || other.sex == sex));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, uid, nickname, avatar, sex);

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
  const factory _ListElement(
      {final String? uid,
      final String? nickname,
      final String? avatar,
      final String? sex}) = _$ListElementImpl;

  factory _ListElement.fromJson(Map<String, dynamic> json) =
      _$ListElementImpl.fromJson;

  @override
  String? get uid;
  @override
  String? get nickname;
  @override
  String? get avatar;
  @override
  String? get sex;
  @override
  @JsonKey(ignore: true)
  _$$ListElementImplCopyWith<_$ListElementImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
