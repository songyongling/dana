// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room_rank_hour_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoomRankHourEntity _$RoomRankHourEntityFromJson(Map<String, dynamic> json) {
  return _RoomRankHourEntity.fromJson(json);
}

/// @nodoc
mixin _$RoomRankHourEntity {
  List<PrevHourTopRoom>? get rankLists => throw _privateConstructorUsedError;
  List<PrevHourTopRoom>? get prevHourTopRoom =>
      throw _privateConstructorUsedError;
  PrevHourTopRoom? get userInfo => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomRankHourEntityCopyWith<RoomRankHourEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomRankHourEntityCopyWith<$Res> {
  factory $RoomRankHourEntityCopyWith(
          RoomRankHourEntity value, $Res Function(RoomRankHourEntity) then) =
      _$RoomRankHourEntityCopyWithImpl<$Res, RoomRankHourEntity>;
  @useResult
  $Res call(
      {List<PrevHourTopRoom>? rankLists,
      List<PrevHourTopRoom>? prevHourTopRoom,
      PrevHourTopRoom? userInfo});

  $PrevHourTopRoomCopyWith<$Res>? get userInfo;
}

/// @nodoc
class _$RoomRankHourEntityCopyWithImpl<$Res, $Val extends RoomRankHourEntity>
    implements $RoomRankHourEntityCopyWith<$Res> {
  _$RoomRankHourEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rankLists = freezed,
    Object? prevHourTopRoom = freezed,
    Object? userInfo = freezed,
  }) {
    return _then(_value.copyWith(
      rankLists: freezed == rankLists
          ? _value.rankLists
          : rankLists // ignore: cast_nullable_to_non_nullable
              as List<PrevHourTopRoom>?,
      prevHourTopRoom: freezed == prevHourTopRoom
          ? _value.prevHourTopRoom
          : prevHourTopRoom // ignore: cast_nullable_to_non_nullable
              as List<PrevHourTopRoom>?,
      userInfo: freezed == userInfo
          ? _value.userInfo
          : userInfo // ignore: cast_nullable_to_non_nullable
              as PrevHourTopRoom?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PrevHourTopRoomCopyWith<$Res>? get userInfo {
    if (_value.userInfo == null) {
      return null;
    }

    return $PrevHourTopRoomCopyWith<$Res>(_value.userInfo!, (value) {
      return _then(_value.copyWith(userInfo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RoomRankHourEntityImplCopyWith<$Res>
    implements $RoomRankHourEntityCopyWith<$Res> {
  factory _$$RoomRankHourEntityImplCopyWith(_$RoomRankHourEntityImpl value,
          $Res Function(_$RoomRankHourEntityImpl) then) =
      __$$RoomRankHourEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<PrevHourTopRoom>? rankLists,
      List<PrevHourTopRoom>? prevHourTopRoom,
      PrevHourTopRoom? userInfo});

  @override
  $PrevHourTopRoomCopyWith<$Res>? get userInfo;
}

/// @nodoc
class __$$RoomRankHourEntityImplCopyWithImpl<$Res>
    extends _$RoomRankHourEntityCopyWithImpl<$Res, _$RoomRankHourEntityImpl>
    implements _$$RoomRankHourEntityImplCopyWith<$Res> {
  __$$RoomRankHourEntityImplCopyWithImpl(_$RoomRankHourEntityImpl _value,
      $Res Function(_$RoomRankHourEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rankLists = freezed,
    Object? prevHourTopRoom = freezed,
    Object? userInfo = freezed,
  }) {
    return _then(_$RoomRankHourEntityImpl(
      rankLists: freezed == rankLists
          ? _value._rankLists
          : rankLists // ignore: cast_nullable_to_non_nullable
              as List<PrevHourTopRoom>?,
      prevHourTopRoom: freezed == prevHourTopRoom
          ? _value._prevHourTopRoom
          : prevHourTopRoom // ignore: cast_nullable_to_non_nullable
              as List<PrevHourTopRoom>?,
      userInfo: freezed == userInfo
          ? _value.userInfo
          : userInfo // ignore: cast_nullable_to_non_nullable
              as PrevHourTopRoom?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomRankHourEntityImpl implements _RoomRankHourEntity {
  const _$RoomRankHourEntityImpl(
      {final List<PrevHourTopRoom>? rankLists,
      final List<PrevHourTopRoom>? prevHourTopRoom,
      this.userInfo})
      : _rankLists = rankLists,
        _prevHourTopRoom = prevHourTopRoom;

  factory _$RoomRankHourEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomRankHourEntityImplFromJson(json);

  final List<PrevHourTopRoom>? _rankLists;
  @override
  List<PrevHourTopRoom>? get rankLists {
    final value = _rankLists;
    if (value == null) return null;
    if (_rankLists is EqualUnmodifiableListView) return _rankLists;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<PrevHourTopRoom>? _prevHourTopRoom;
  @override
  List<PrevHourTopRoom>? get prevHourTopRoom {
    final value = _prevHourTopRoom;
    if (value == null) return null;
    if (_prevHourTopRoom is EqualUnmodifiableListView) return _prevHourTopRoom;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final PrevHourTopRoom? userInfo;

  @override
  String toString() {
    return 'RoomRankHourEntity(rankLists: $rankLists, prevHourTopRoom: $prevHourTopRoom, userInfo: $userInfo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomRankHourEntityImpl &&
            const DeepCollectionEquality()
                .equals(other._rankLists, _rankLists) &&
            const DeepCollectionEquality()
                .equals(other._prevHourTopRoom, _prevHourTopRoom) &&
            (identical(other.userInfo, userInfo) ||
                other.userInfo == userInfo));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_rankLists),
      const DeepCollectionEquality().hash(_prevHourTopRoom),
      userInfo);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomRankHourEntityImplCopyWith<_$RoomRankHourEntityImpl> get copyWith =>
      __$$RoomRankHourEntityImplCopyWithImpl<_$RoomRankHourEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomRankHourEntityImplToJson(
      this,
    );
  }
}

abstract class _RoomRankHourEntity implements RoomRankHourEntity {
  const factory _RoomRankHourEntity(
      {final List<PrevHourTopRoom>? rankLists,
      final List<PrevHourTopRoom>? prevHourTopRoom,
      final PrevHourTopRoom? userInfo}) = _$RoomRankHourEntityImpl;

  factory _RoomRankHourEntity.fromJson(Map<String, dynamic> json) =
      _$RoomRankHourEntityImpl.fromJson;

  @override
  List<PrevHourTopRoom>? get rankLists;
  @override
  List<PrevHourTopRoom>? get prevHourTopRoom;
  @override
  PrevHourTopRoom? get userInfo;
  @override
  @JsonKey(ignore: true)
  _$$RoomRankHourEntityImplCopyWith<_$RoomRankHourEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrevHourTopRoom _$PrevHourTopRoomFromJson(Map<String, dynamic> json) {
  return _PrevHourTopRoom.fromJson(json);
}

/// @nodoc
mixin _$PrevHourTopRoom {
  String? get uid => throw _privateConstructorUsedError;
  String? get score => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  String? get diff => throw _privateConstructorUsedError;
  String? get rank => throw _privateConstructorUsedError;
  List<PrevHourTopRoomUserList>? get userLists =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PrevHourTopRoomCopyWith<PrevHourTopRoom> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrevHourTopRoomCopyWith<$Res> {
  factory $PrevHourTopRoomCopyWith(
          PrevHourTopRoom value, $Res Function(PrevHourTopRoom) then) =
      _$PrevHourTopRoomCopyWithImpl<$Res, PrevHourTopRoom>;
  @useResult
  $Res call(
      {String? uid,
      String? score,
      String? nickname,
      String? avatar,
      String? diff,
      String? rank,
      List<PrevHourTopRoomUserList>? userLists});
}

/// @nodoc
class _$PrevHourTopRoomCopyWithImpl<$Res, $Val extends PrevHourTopRoom>
    implements $PrevHourTopRoomCopyWith<$Res> {
  _$PrevHourTopRoomCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? score = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? diff = freezed,
    Object? rank = freezed,
    Object? userLists = freezed,
  }) {
    return _then(_value.copyWith(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      diff: freezed == diff
          ? _value.diff
          : diff // ignore: cast_nullable_to_non_nullable
              as String?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
      userLists: freezed == userLists
          ? _value.userLists
          : userLists // ignore: cast_nullable_to_non_nullable
              as List<PrevHourTopRoomUserList>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PrevHourTopRoomImplCopyWith<$Res>
    implements $PrevHourTopRoomCopyWith<$Res> {
  factory _$$PrevHourTopRoomImplCopyWith(_$PrevHourTopRoomImpl value,
          $Res Function(_$PrevHourTopRoomImpl) then) =
      __$$PrevHourTopRoomImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? uid,
      String? score,
      String? nickname,
      String? avatar,
      String? diff,
      String? rank,
      List<PrevHourTopRoomUserList>? userLists});
}

/// @nodoc
class __$$PrevHourTopRoomImplCopyWithImpl<$Res>
    extends _$PrevHourTopRoomCopyWithImpl<$Res, _$PrevHourTopRoomImpl>
    implements _$$PrevHourTopRoomImplCopyWith<$Res> {
  __$$PrevHourTopRoomImplCopyWithImpl(
      _$PrevHourTopRoomImpl _value, $Res Function(_$PrevHourTopRoomImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? score = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? diff = freezed,
    Object? rank = freezed,
    Object? userLists = freezed,
  }) {
    return _then(_$PrevHourTopRoomImpl(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      diff: freezed == diff
          ? _value.diff
          : diff // ignore: cast_nullable_to_non_nullable
              as String?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
      userLists: freezed == userLists
          ? _value._userLists
          : userLists // ignore: cast_nullable_to_non_nullable
              as List<PrevHourTopRoomUserList>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PrevHourTopRoomImpl implements _PrevHourTopRoom {
  const _$PrevHourTopRoomImpl(
      {this.uid,
      this.score,
      this.nickname,
      this.avatar,
      this.diff,
      this.rank,
      final List<PrevHourTopRoomUserList>? userLists})
      : _userLists = userLists;

  factory _$PrevHourTopRoomImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrevHourTopRoomImplFromJson(json);

  @override
  final String? uid;
  @override
  final String? score;
  @override
  final String? nickname;
  @override
  final String? avatar;
  @override
  final String? diff;
  @override
  final String? rank;
  final List<PrevHourTopRoomUserList>? _userLists;
  @override
  List<PrevHourTopRoomUserList>? get userLists {
    final value = _userLists;
    if (value == null) return null;
    if (_userLists is EqualUnmodifiableListView) return _userLists;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'PrevHourTopRoom(uid: $uid, score: $score, nickname: $nickname, avatar: $avatar, diff: $diff, rank: $rank, userLists: $userLists)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrevHourTopRoomImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.diff, diff) || other.diff == diff) &&
            (identical(other.rank, rank) || other.rank == rank) &&
            const DeepCollectionEquality()
                .equals(other._userLists, _userLists));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, uid, score, nickname, avatar,
      diff, rank, const DeepCollectionEquality().hash(_userLists));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PrevHourTopRoomImplCopyWith<_$PrevHourTopRoomImpl> get copyWith =>
      __$$PrevHourTopRoomImplCopyWithImpl<_$PrevHourTopRoomImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrevHourTopRoomImplToJson(
      this,
    );
  }
}

abstract class _PrevHourTopRoom implements PrevHourTopRoom {
  const factory _PrevHourTopRoom(
      {final String? uid,
      final String? score,
      final String? nickname,
      final String? avatar,
      final String? diff,
      final String? rank,
      final List<PrevHourTopRoomUserList>? userLists}) = _$PrevHourTopRoomImpl;

  factory _PrevHourTopRoom.fromJson(Map<String, dynamic> json) =
      _$PrevHourTopRoomImpl.fromJson;

  @override
  String? get uid;
  @override
  String? get score;
  @override
  String? get nickname;
  @override
  String? get avatar;
  @override
  String? get diff;
  @override
  String? get rank;
  @override
  List<PrevHourTopRoomUserList>? get userLists;
  @override
  @JsonKey(ignore: true)
  _$$PrevHourTopRoomImplCopyWith<_$PrevHourTopRoomImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrevHourTopRoomUserList _$PrevHourTopRoomUserListFromJson(
    Map<String, dynamic> json) {
  return _PrevHourTopRoomUserList.fromJson(json);
}

/// @nodoc
mixin _$PrevHourTopRoomUserList {
  String? get uid => throw _privateConstructorUsedError;
  String? get score => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  String? get diff => throw _privateConstructorUsedError;
  String? get rank => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PrevHourTopRoomUserListCopyWith<PrevHourTopRoomUserList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrevHourTopRoomUserListCopyWith<$Res> {
  factory $PrevHourTopRoomUserListCopyWith(PrevHourTopRoomUserList value,
          $Res Function(PrevHourTopRoomUserList) then) =
      _$PrevHourTopRoomUserListCopyWithImpl<$Res, PrevHourTopRoomUserList>;
  @useResult
  $Res call(
      {String? uid,
      String? score,
      String? nickname,
      String? avatar,
      String? diff,
      String? rank});
}

/// @nodoc
class _$PrevHourTopRoomUserListCopyWithImpl<$Res,
        $Val extends PrevHourTopRoomUserList>
    implements $PrevHourTopRoomUserListCopyWith<$Res> {
  _$PrevHourTopRoomUserListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? score = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? diff = freezed,
    Object? rank = freezed,
  }) {
    return _then(_value.copyWith(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      diff: freezed == diff
          ? _value.diff
          : diff // ignore: cast_nullable_to_non_nullable
              as String?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PrevHourTopRoomUserListImplCopyWith<$Res>
    implements $PrevHourTopRoomUserListCopyWith<$Res> {
  factory _$$PrevHourTopRoomUserListImplCopyWith(
          _$PrevHourTopRoomUserListImpl value,
          $Res Function(_$PrevHourTopRoomUserListImpl) then) =
      __$$PrevHourTopRoomUserListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? uid,
      String? score,
      String? nickname,
      String? avatar,
      String? diff,
      String? rank});
}

/// @nodoc
class __$$PrevHourTopRoomUserListImplCopyWithImpl<$Res>
    extends _$PrevHourTopRoomUserListCopyWithImpl<$Res,
        _$PrevHourTopRoomUserListImpl>
    implements _$$PrevHourTopRoomUserListImplCopyWith<$Res> {
  __$$PrevHourTopRoomUserListImplCopyWithImpl(
      _$PrevHourTopRoomUserListImpl _value,
      $Res Function(_$PrevHourTopRoomUserListImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? score = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? diff = freezed,
    Object? rank = freezed,
  }) {
    return _then(_$PrevHourTopRoomUserListImpl(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      diff: freezed == diff
          ? _value.diff
          : diff // ignore: cast_nullable_to_non_nullable
              as String?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PrevHourTopRoomUserListImpl implements _PrevHourTopRoomUserList {
  const _$PrevHourTopRoomUserListImpl(
      {this.uid, this.score, this.nickname, this.avatar, this.diff, this.rank});

  factory _$PrevHourTopRoomUserListImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrevHourTopRoomUserListImplFromJson(json);

  @override
  final String? uid;
  @override
  final String? score;
  @override
  final String? nickname;
  @override
  final String? avatar;
  @override
  final String? diff;
  @override
  final String? rank;

  @override
  String toString() {
    return 'PrevHourTopRoomUserList(uid: $uid, score: $score, nickname: $nickname, avatar: $avatar, diff: $diff, rank: $rank)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrevHourTopRoomUserListImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.diff, diff) || other.diff == diff) &&
            (identical(other.rank, rank) || other.rank == rank));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, uid, score, nickname, avatar, diff, rank);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PrevHourTopRoomUserListImplCopyWith<_$PrevHourTopRoomUserListImpl>
      get copyWith => __$$PrevHourTopRoomUserListImplCopyWithImpl<
          _$PrevHourTopRoomUserListImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrevHourTopRoomUserListImplToJson(
      this,
    );
  }
}

abstract class _PrevHourTopRoomUserList implements PrevHourTopRoomUserList {
  const factory _PrevHourTopRoomUserList(
      {final String? uid,
      final String? score,
      final String? nickname,
      final String? avatar,
      final String? diff,
      final String? rank}) = _$PrevHourTopRoomUserListImpl;

  factory _PrevHourTopRoomUserList.fromJson(Map<String, dynamic> json) =
      _$PrevHourTopRoomUserListImpl.fromJson;

  @override
  String? get uid;
  @override
  String? get score;
  @override
  String? get nickname;
  @override
  String? get avatar;
  @override
  String? get diff;
  @override
  String? get rank;
  @override
  @JsonKey(ignore: true)
  _$$PrevHourTopRoomUserListImplCopyWith<_$PrevHourTopRoomUserListImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UserInfo _$UserInfoFromJson(Map<String, dynamic> json) {
  return _UserInfo.fromJson(json);
}

/// @nodoc
mixin _$UserInfo {
  String? get uid => throw _privateConstructorUsedError;
  String? get score => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  String? get diff => throw _privateConstructorUsedError;
  String? get rank => throw _privateConstructorUsedError;
  List<UserInfoUserList>? get userLists => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserInfoCopyWith<UserInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserInfoCopyWith<$Res> {
  factory $UserInfoCopyWith(UserInfo value, $Res Function(UserInfo) then) =
      _$UserInfoCopyWithImpl<$Res, UserInfo>;
  @useResult
  $Res call(
      {String? uid,
      String? score,
      String? nickname,
      String? avatar,
      String? diff,
      String? rank,
      List<UserInfoUserList>? userLists});
}

/// @nodoc
class _$UserInfoCopyWithImpl<$Res, $Val extends UserInfo>
    implements $UserInfoCopyWith<$Res> {
  _$UserInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? score = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? diff = freezed,
    Object? rank = freezed,
    Object? userLists = freezed,
  }) {
    return _then(_value.copyWith(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      diff: freezed == diff
          ? _value.diff
          : diff // ignore: cast_nullable_to_non_nullable
              as String?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
      userLists: freezed == userLists
          ? _value.userLists
          : userLists // ignore: cast_nullable_to_non_nullable
              as List<UserInfoUserList>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserInfoImplCopyWith<$Res>
    implements $UserInfoCopyWith<$Res> {
  factory _$$UserInfoImplCopyWith(
          _$UserInfoImpl value, $Res Function(_$UserInfoImpl) then) =
      __$$UserInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? uid,
      String? score,
      String? nickname,
      String? avatar,
      String? diff,
      String? rank,
      List<UserInfoUserList>? userLists});
}

/// @nodoc
class __$$UserInfoImplCopyWithImpl<$Res>
    extends _$UserInfoCopyWithImpl<$Res, _$UserInfoImpl>
    implements _$$UserInfoImplCopyWith<$Res> {
  __$$UserInfoImplCopyWithImpl(
      _$UserInfoImpl _value, $Res Function(_$UserInfoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? score = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? diff = freezed,
    Object? rank = freezed,
    Object? userLists = freezed,
  }) {
    return _then(_$UserInfoImpl(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      diff: freezed == diff
          ? _value.diff
          : diff // ignore: cast_nullable_to_non_nullable
              as String?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
      userLists: freezed == userLists
          ? _value._userLists
          : userLists // ignore: cast_nullable_to_non_nullable
              as List<UserInfoUserList>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserInfoImpl implements _UserInfo {
  const _$UserInfoImpl(
      {this.uid,
      this.score,
      this.nickname,
      this.avatar,
      this.diff,
      this.rank,
      final List<UserInfoUserList>? userLists})
      : _userLists = userLists;

  factory _$UserInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserInfoImplFromJson(json);

  @override
  final String? uid;
  @override
  final String? score;
  @override
  final String? nickname;
  @override
  final String? avatar;
  @override
  final String? diff;
  @override
  final String? rank;
  final List<UserInfoUserList>? _userLists;
  @override
  List<UserInfoUserList>? get userLists {
    final value = _userLists;
    if (value == null) return null;
    if (_userLists is EqualUnmodifiableListView) return _userLists;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'UserInfo(uid: $uid, score: $score, nickname: $nickname, avatar: $avatar, diff: $diff, rank: $rank, userLists: $userLists)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserInfoImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.diff, diff) || other.diff == diff) &&
            (identical(other.rank, rank) || other.rank == rank) &&
            const DeepCollectionEquality()
                .equals(other._userLists, _userLists));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, uid, score, nickname, avatar,
      diff, rank, const DeepCollectionEquality().hash(_userLists));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserInfoImplCopyWith<_$UserInfoImpl> get copyWith =>
      __$$UserInfoImplCopyWithImpl<_$UserInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserInfoImplToJson(
      this,
    );
  }
}

abstract class _UserInfo implements UserInfo {
  const factory _UserInfo(
      {final String? uid,
      final String? score,
      final String? nickname,
      final String? avatar,
      final String? diff,
      final String? rank,
      final List<UserInfoUserList>? userLists}) = _$UserInfoImpl;

  factory _UserInfo.fromJson(Map<String, dynamic> json) =
      _$UserInfoImpl.fromJson;

  @override
  String? get uid;
  @override
  String? get score;
  @override
  String? get nickname;
  @override
  String? get avatar;
  @override
  String? get diff;
  @override
  String? get rank;
  @override
  List<UserInfoUserList>? get userLists;
  @override
  @JsonKey(ignore: true)
  _$$UserInfoImplCopyWith<_$UserInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserInfoUserList _$UserInfoUserListFromJson(Map<String, dynamic> json) {
  return _UserInfoUserList.fromJson(json);
}

/// @nodoc
mixin _$UserInfoUserList {
  String? get uid => throw _privateConstructorUsedError;
  String? get score => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  String? get diff => throw _privateConstructorUsedError;
  String? get rank => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserInfoUserListCopyWith<UserInfoUserList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserInfoUserListCopyWith<$Res> {
  factory $UserInfoUserListCopyWith(
          UserInfoUserList value, $Res Function(UserInfoUserList) then) =
      _$UserInfoUserListCopyWithImpl<$Res, UserInfoUserList>;
  @useResult
  $Res call(
      {String? uid,
      String? score,
      String? nickname,
      String? avatar,
      String? diff,
      String? rank});
}

/// @nodoc
class _$UserInfoUserListCopyWithImpl<$Res, $Val extends UserInfoUserList>
    implements $UserInfoUserListCopyWith<$Res> {
  _$UserInfoUserListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? score = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? diff = freezed,
    Object? rank = freezed,
  }) {
    return _then(_value.copyWith(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      diff: freezed == diff
          ? _value.diff
          : diff // ignore: cast_nullable_to_non_nullable
              as String?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserInfoUserListImplCopyWith<$Res>
    implements $UserInfoUserListCopyWith<$Res> {
  factory _$$UserInfoUserListImplCopyWith(_$UserInfoUserListImpl value,
          $Res Function(_$UserInfoUserListImpl) then) =
      __$$UserInfoUserListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? uid,
      String? score,
      String? nickname,
      String? avatar,
      String? diff,
      String? rank});
}

/// @nodoc
class __$$UserInfoUserListImplCopyWithImpl<$Res>
    extends _$UserInfoUserListCopyWithImpl<$Res, _$UserInfoUserListImpl>
    implements _$$UserInfoUserListImplCopyWith<$Res> {
  __$$UserInfoUserListImplCopyWithImpl(_$UserInfoUserListImpl _value,
      $Res Function(_$UserInfoUserListImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? score = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? diff = freezed,
    Object? rank = freezed,
  }) {
    return _then(_$UserInfoUserListImpl(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      diff: freezed == diff
          ? _value.diff
          : diff // ignore: cast_nullable_to_non_nullable
              as String?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserInfoUserListImpl implements _UserInfoUserList {
  const _$UserInfoUserListImpl(
      {this.uid, this.score, this.nickname, this.avatar, this.diff, this.rank});

  factory _$UserInfoUserListImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserInfoUserListImplFromJson(json);

  @override
  final String? uid;
  @override
  final String? score;
  @override
  final String? nickname;
  @override
  final String? avatar;
  @override
  final String? diff;
  @override
  final String? rank;

  @override
  String toString() {
    return 'UserInfoUserList(uid: $uid, score: $score, nickname: $nickname, avatar: $avatar, diff: $diff, rank: $rank)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserInfoUserListImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.diff, diff) || other.diff == diff) &&
            (identical(other.rank, rank) || other.rank == rank));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, uid, score, nickname, avatar, diff, rank);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserInfoUserListImplCopyWith<_$UserInfoUserListImpl> get copyWith =>
      __$$UserInfoUserListImplCopyWithImpl<_$UserInfoUserListImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserInfoUserListImplToJson(
      this,
    );
  }
}

abstract class _UserInfoUserList implements UserInfoUserList {
  const factory _UserInfoUserList(
      {final String? uid,
      final String? score,
      final String? nickname,
      final String? avatar,
      final String? diff,
      final String? rank}) = _$UserInfoUserListImpl;

  factory _UserInfoUserList.fromJson(Map<String, dynamic> json) =
      _$UserInfoUserListImpl.fromJson;

  @override
  String? get uid;
  @override
  String? get score;
  @override
  String? get nickname;
  @override
  String? get avatar;
  @override
  String? get diff;
  @override
  String? get rank;
  @override
  @JsonKey(ignore: true)
  _$$UserInfoUserListImplCopyWith<_$UserInfoUserListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
