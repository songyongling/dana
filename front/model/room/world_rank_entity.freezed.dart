// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'world_rank_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WorldRankEntity _$WorldRankEntityFromJson(Map<String, dynamic> json) {
  return _WorldRankEntity.fromJson(json);
}

/// @nodoc
mixin _$WorldRankEntity {
  List<ListElement>? get list => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WorldRankEntityCopyWith<WorldRankEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorldRankEntityCopyWith<$Res> {
  factory $WorldRankEntityCopyWith(
          WorldRankEntity value, $Res Function(WorldRankEntity) then) =
      _$WorldRankEntityCopyWithImpl<$Res, WorldRankEntity>;
  @useResult
  $Res call({List<ListElement>? list});
}

/// @nodoc
class _$WorldRankEntityCopyWithImpl<$Res, $Val extends WorldRankEntity>
    implements $WorldRankEntityCopyWith<$Res> {
  _$WorldRankEntityCopyWithImpl(this._value, this._then);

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
abstract class _$$WorldRankEntityImplCopyWith<$Res>
    implements $WorldRankEntityCopyWith<$Res> {
  factory _$$WorldRankEntityImplCopyWith(_$WorldRankEntityImpl value,
          $Res Function(_$WorldRankEntityImpl) then) =
      __$$WorldRankEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ListElement>? list});
}

/// @nodoc
class __$$WorldRankEntityImplCopyWithImpl<$Res>
    extends _$WorldRankEntityCopyWithImpl<$Res, _$WorldRankEntityImpl>
    implements _$$WorldRankEntityImplCopyWith<$Res> {
  __$$WorldRankEntityImplCopyWithImpl(
      _$WorldRankEntityImpl _value, $Res Function(_$WorldRankEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_$WorldRankEntityImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ListElement>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorldRankEntityImpl implements _WorldRankEntity {
  const _$WorldRankEntityImpl({final List<ListElement>? list}) : _list = list;

  factory _$WorldRankEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorldRankEntityImplFromJson(json);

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
    return 'WorldRankEntity(list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorldRankEntityImpl &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WorldRankEntityImplCopyWith<_$WorldRankEntityImpl> get copyWith =>
      __$$WorldRankEntityImplCopyWithImpl<_$WorldRankEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorldRankEntityImplToJson(
      this,
    );
  }
}

abstract class _WorldRankEntity implements WorldRankEntity {
  const factory _WorldRankEntity({final List<ListElement>? list}) =
      _$WorldRankEntityImpl;

  factory _WorldRankEntity.fromJson(Map<String, dynamic> json) =
      _$WorldRankEntityImpl.fromJson;

  @override
  List<ListElement>? get list;
  @override
  @JsonKey(ignore: true)
  _$$WorldRankEntityImplCopyWith<_$WorldRankEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ListElement _$ListElementFromJson(Map<String, dynamic> json) {
  return _ListElement.fromJson(json);
}

/// @nodoc
mixin _$ListElement {
  String? get rid => throw _privateConstructorUsedError;
  @JsonKey(name: 'r_nickname')
  String? get rNickname => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;
  @JsonKey(name: 'u_nickname')
  String? get uNickname => throw _privateConstructorUsedError;
  @JsonKey(name: 'u_avatar')
  String? get uAvatar => throw _privateConstructorUsedError;
  String? get tuid => throw _privateConstructorUsedError;
  @JsonKey(name: 't_nickname')
  String? get tNickname => throw _privateConstructorUsedError;
  @JsonKey(name: 't_avatar')
  String? get tAvatar => throw _privateConstructorUsedError;
  @JsonKey(name: 'gift_name')
  String? get giftName => throw _privateConstructorUsedError;
  @JsonKey(name: 'gift_img')
  String? get giftImg => throw _privateConstructorUsedError;
  @JsonKey(name: 'gift_num')
  String? get giftNum => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;
  String? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'in_room')
  String? get inRoom => throw _privateConstructorUsedError;
  String? get nobleLevelName => throw _privateConstructorUsedError;
  String? get nobleLevel => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;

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
  $Res call(
      {String? rid,
      @JsonKey(name: 'r_nickname') String? rNickname,
      String? uid,
      @JsonKey(name: 'u_nickname') String? uNickname,
      @JsonKey(name: 'u_avatar') String? uAvatar,
      String? tuid,
      @JsonKey(name: 't_nickname') String? tNickname,
      @JsonKey(name: 't_avatar') String? tAvatar,
      @JsonKey(name: 'gift_name') String? giftName,
      @JsonKey(name: 'gift_img') String? giftImg,
      @JsonKey(name: 'gift_num') String? giftNum,
      @JsonKey(name: 'created_at') String? createdAt,
      String? type,
      @JsonKey(name: 'in_room') String? inRoom,
      String? nobleLevelName,
      String? nobleLevel,
      String? nickname,
      String? avatar});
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
    Object? rid = freezed,
    Object? rNickname = freezed,
    Object? uid = freezed,
    Object? uNickname = freezed,
    Object? uAvatar = freezed,
    Object? tuid = freezed,
    Object? tNickname = freezed,
    Object? tAvatar = freezed,
    Object? giftName = freezed,
    Object? giftImg = freezed,
    Object? giftNum = freezed,
    Object? createdAt = freezed,
    Object? type = freezed,
    Object? inRoom = freezed,
    Object? nobleLevelName = freezed,
    Object? nobleLevel = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
  }) {
    return _then(_value.copyWith(
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
      rNickname: freezed == rNickname
          ? _value.rNickname
          : rNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      uNickname: freezed == uNickname
          ? _value.uNickname
          : uNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      uAvatar: freezed == uAvatar
          ? _value.uAvatar
          : uAvatar // ignore: cast_nullable_to_non_nullable
              as String?,
      tuid: freezed == tuid
          ? _value.tuid
          : tuid // ignore: cast_nullable_to_non_nullable
              as String?,
      tNickname: freezed == tNickname
          ? _value.tNickname
          : tNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      tAvatar: freezed == tAvatar
          ? _value.tAvatar
          : tAvatar // ignore: cast_nullable_to_non_nullable
              as String?,
      giftName: freezed == giftName
          ? _value.giftName
          : giftName // ignore: cast_nullable_to_non_nullable
              as String?,
      giftImg: freezed == giftImg
          ? _value.giftImg
          : giftImg // ignore: cast_nullable_to_non_nullable
              as String?,
      giftNum: freezed == giftNum
          ? _value.giftNum
          : giftNum // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      inRoom: freezed == inRoom
          ? _value.inRoom
          : inRoom // ignore: cast_nullable_to_non_nullable
              as String?,
      nobleLevelName: freezed == nobleLevelName
          ? _value.nobleLevelName
          : nobleLevelName // ignore: cast_nullable_to_non_nullable
              as String?,
      nobleLevel: freezed == nobleLevel
          ? _value.nobleLevel
          : nobleLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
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
  $Res call(
      {String? rid,
      @JsonKey(name: 'r_nickname') String? rNickname,
      String? uid,
      @JsonKey(name: 'u_nickname') String? uNickname,
      @JsonKey(name: 'u_avatar') String? uAvatar,
      String? tuid,
      @JsonKey(name: 't_nickname') String? tNickname,
      @JsonKey(name: 't_avatar') String? tAvatar,
      @JsonKey(name: 'gift_name') String? giftName,
      @JsonKey(name: 'gift_img') String? giftImg,
      @JsonKey(name: 'gift_num') String? giftNum,
      @JsonKey(name: 'created_at') String? createdAt,
      String? type,
      @JsonKey(name: 'in_room') String? inRoom,
      String? nobleLevelName,
      String? nobleLevel,
      String? nickname,
      String? avatar});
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
    Object? rid = freezed,
    Object? rNickname = freezed,
    Object? uid = freezed,
    Object? uNickname = freezed,
    Object? uAvatar = freezed,
    Object? tuid = freezed,
    Object? tNickname = freezed,
    Object? tAvatar = freezed,
    Object? giftName = freezed,
    Object? giftImg = freezed,
    Object? giftNum = freezed,
    Object? createdAt = freezed,
    Object? type = freezed,
    Object? inRoom = freezed,
    Object? nobleLevelName = freezed,
    Object? nobleLevel = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
  }) {
    return _then(_$ListElementImpl(
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
      rNickname: freezed == rNickname
          ? _value.rNickname
          : rNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      uNickname: freezed == uNickname
          ? _value.uNickname
          : uNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      uAvatar: freezed == uAvatar
          ? _value.uAvatar
          : uAvatar // ignore: cast_nullable_to_non_nullable
              as String?,
      tuid: freezed == tuid
          ? _value.tuid
          : tuid // ignore: cast_nullable_to_non_nullable
              as String?,
      tNickname: freezed == tNickname
          ? _value.tNickname
          : tNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      tAvatar: freezed == tAvatar
          ? _value.tAvatar
          : tAvatar // ignore: cast_nullable_to_non_nullable
              as String?,
      giftName: freezed == giftName
          ? _value.giftName
          : giftName // ignore: cast_nullable_to_non_nullable
              as String?,
      giftImg: freezed == giftImg
          ? _value.giftImg
          : giftImg // ignore: cast_nullable_to_non_nullable
              as String?,
      giftNum: freezed == giftNum
          ? _value.giftNum
          : giftNum // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      inRoom: freezed == inRoom
          ? _value.inRoom
          : inRoom // ignore: cast_nullable_to_non_nullable
              as String?,
      nobleLevelName: freezed == nobleLevelName
          ? _value.nobleLevelName
          : nobleLevelName // ignore: cast_nullable_to_non_nullable
              as String?,
      nobleLevel: freezed == nobleLevel
          ? _value.nobleLevel
          : nobleLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListElementImpl implements _ListElement {
  const _$ListElementImpl(
      {this.rid,
      @JsonKey(name: 'r_nickname') this.rNickname,
      this.uid,
      @JsonKey(name: 'u_nickname') this.uNickname,
      @JsonKey(name: 'u_avatar') this.uAvatar,
      this.tuid,
      @JsonKey(name: 't_nickname') this.tNickname,
      @JsonKey(name: 't_avatar') this.tAvatar,
      @JsonKey(name: 'gift_name') this.giftName,
      @JsonKey(name: 'gift_img') this.giftImg,
      @JsonKey(name: 'gift_num') this.giftNum,
      @JsonKey(name: 'created_at') this.createdAt,
      this.type,
      @JsonKey(name: 'in_room') this.inRoom,
      this.nobleLevelName,
      this.nobleLevel,
      this.nickname,
      this.avatar});

  factory _$ListElementImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListElementImplFromJson(json);

  @override
  final String? rid;
  @override
  @JsonKey(name: 'r_nickname')
  final String? rNickname;
  @override
  final String? uid;
  @override
  @JsonKey(name: 'u_nickname')
  final String? uNickname;
  @override
  @JsonKey(name: 'u_avatar')
  final String? uAvatar;
  @override
  final String? tuid;
  @override
  @JsonKey(name: 't_nickname')
  final String? tNickname;
  @override
  @JsonKey(name: 't_avatar')
  final String? tAvatar;
  @override
  @JsonKey(name: 'gift_name')
  final String? giftName;
  @override
  @JsonKey(name: 'gift_img')
  final String? giftImg;
  @override
  @JsonKey(name: 'gift_num')
  final String? giftNum;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  final String? type;
  @override
  @JsonKey(name: 'in_room')
  final String? inRoom;
  @override
  final String? nobleLevelName;
  @override
  final String? nobleLevel;
  @override
  final String? nickname;
  @override
  final String? avatar;

  @override
  String toString() {
    return 'ListElement(rid: $rid, rNickname: $rNickname, uid: $uid, uNickname: $uNickname, uAvatar: $uAvatar, tuid: $tuid, tNickname: $tNickname, tAvatar: $tAvatar, giftName: $giftName, giftImg: $giftImg, giftNum: $giftNum, createdAt: $createdAt, type: $type, inRoom: $inRoom, nobleLevelName: $nobleLevelName, nobleLevel: $nobleLevel, nickname: $nickname, avatar: $avatar)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListElementImpl &&
            (identical(other.rid, rid) || other.rid == rid) &&
            (identical(other.rNickname, rNickname) ||
                other.rNickname == rNickname) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.uNickname, uNickname) ||
                other.uNickname == uNickname) &&
            (identical(other.uAvatar, uAvatar) || other.uAvatar == uAvatar) &&
            (identical(other.tuid, tuid) || other.tuid == tuid) &&
            (identical(other.tNickname, tNickname) ||
                other.tNickname == tNickname) &&
            (identical(other.tAvatar, tAvatar) || other.tAvatar == tAvatar) &&
            (identical(other.giftName, giftName) ||
                other.giftName == giftName) &&
            (identical(other.giftImg, giftImg) || other.giftImg == giftImg) &&
            (identical(other.giftNum, giftNum) || other.giftNum == giftNum) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.inRoom, inRoom) || other.inRoom == inRoom) &&
            (identical(other.nobleLevelName, nobleLevelName) ||
                other.nobleLevelName == nobleLevelName) &&
            (identical(other.nobleLevel, nobleLevel) ||
                other.nobleLevel == nobleLevel) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.avatar, avatar) || other.avatar == avatar));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      rid,
      rNickname,
      uid,
      uNickname,
      uAvatar,
      tuid,
      tNickname,
      tAvatar,
      giftName,
      giftImg,
      giftNum,
      createdAt,
      type,
      inRoom,
      nobleLevelName,
      nobleLevel,
      nickname,
      avatar);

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
      {final String? rid,
      @JsonKey(name: 'r_nickname') final String? rNickname,
      final String? uid,
      @JsonKey(name: 'u_nickname') final String? uNickname,
      @JsonKey(name: 'u_avatar') final String? uAvatar,
      final String? tuid,
      @JsonKey(name: 't_nickname') final String? tNickname,
      @JsonKey(name: 't_avatar') final String? tAvatar,
      @JsonKey(name: 'gift_name') final String? giftName,
      @JsonKey(name: 'gift_img') final String? giftImg,
      @JsonKey(name: 'gift_num') final String? giftNum,
      @JsonKey(name: 'created_at') final String? createdAt,
      final String? type,
      @JsonKey(name: 'in_room') final String? inRoom,
      final String? nobleLevelName,
      final String? nobleLevel,
      final String? nickname,
      final String? avatar}) = _$ListElementImpl;

  factory _ListElement.fromJson(Map<String, dynamic> json) =
      _$ListElementImpl.fromJson;

  @override
  String? get rid;
  @override
  @JsonKey(name: 'r_nickname')
  String? get rNickname;
  @override
  String? get uid;
  @override
  @JsonKey(name: 'u_nickname')
  String? get uNickname;
  @override
  @JsonKey(name: 'u_avatar')
  String? get uAvatar;
  @override
  String? get tuid;
  @override
  @JsonKey(name: 't_nickname')
  String? get tNickname;
  @override
  @JsonKey(name: 't_avatar')
  String? get tAvatar;
  @override
  @JsonKey(name: 'gift_name')
  String? get giftName;
  @override
  @JsonKey(name: 'gift_img')
  String? get giftImg;
  @override
  @JsonKey(name: 'gift_num')
  String? get giftNum;
  @override
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  String? get type;
  @override
  @JsonKey(name: 'in_room')
  String? get inRoom;
  @override
  String? get nobleLevelName;
  @override
  String? get nobleLevel;
  @override
  String? get nickname;
  @override
  String? get avatar;
  @override
  @JsonKey(ignore: true)
  _$$ListElementImplCopyWith<_$ListElementImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
