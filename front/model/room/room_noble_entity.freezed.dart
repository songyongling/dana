// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room_noble_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoomNobleEntity _$RoomNobleEntityFromJson(Map<String, dynamic> json) {
  return _RoomNobleEntity.fromJson(json);
}

/// @nodoc
mixin _$RoomNobleEntity {
  List<UserRank>? get list => throw _privateConstructorUsedError;
  UserRank? get userRank => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomNobleEntityCopyWith<RoomNobleEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomNobleEntityCopyWith<$Res> {
  factory $RoomNobleEntityCopyWith(
          RoomNobleEntity value, $Res Function(RoomNobleEntity) then) =
      _$RoomNobleEntityCopyWithImpl<$Res, RoomNobleEntity>;
  @useResult
  $Res call({List<UserRank>? list, UserRank? userRank});

  $UserRankCopyWith<$Res>? get userRank;
}

/// @nodoc
class _$RoomNobleEntityCopyWithImpl<$Res, $Val extends RoomNobleEntity>
    implements $RoomNobleEntityCopyWith<$Res> {
  _$RoomNobleEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? userRank = freezed,
  }) {
    return _then(_value.copyWith(
      list: freezed == list
          ? _value.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<UserRank>?,
      userRank: freezed == userRank
          ? _value.userRank
          : userRank // ignore: cast_nullable_to_non_nullable
              as UserRank?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserRankCopyWith<$Res>? get userRank {
    if (_value.userRank == null) {
      return null;
    }

    return $UserRankCopyWith<$Res>(_value.userRank!, (value) {
      return _then(_value.copyWith(userRank: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RoomNobleEntityImplCopyWith<$Res>
    implements $RoomNobleEntityCopyWith<$Res> {
  factory _$$RoomNobleEntityImplCopyWith(_$RoomNobleEntityImpl value,
          $Res Function(_$RoomNobleEntityImpl) then) =
      __$$RoomNobleEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<UserRank>? list, UserRank? userRank});

  @override
  $UserRankCopyWith<$Res>? get userRank;
}

/// @nodoc
class __$$RoomNobleEntityImplCopyWithImpl<$Res>
    extends _$RoomNobleEntityCopyWithImpl<$Res, _$RoomNobleEntityImpl>
    implements _$$RoomNobleEntityImplCopyWith<$Res> {
  __$$RoomNobleEntityImplCopyWithImpl(
      _$RoomNobleEntityImpl _value, $Res Function(_$RoomNobleEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? userRank = freezed,
  }) {
    return _then(_$RoomNobleEntityImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<UserRank>?,
      userRank: freezed == userRank
          ? _value.userRank
          : userRank // ignore: cast_nullable_to_non_nullable
              as UserRank?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomNobleEntityImpl implements _RoomNobleEntity {
  const _$RoomNobleEntityImpl({final List<UserRank>? list, this.userRank})
      : _list = list;

  factory _$RoomNobleEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomNobleEntityImplFromJson(json);

  final List<UserRank>? _list;
  @override
  List<UserRank>? get list {
    final value = _list;
    if (value == null) return null;
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final UserRank? userRank;

  @override
  String toString() {
    return 'RoomNobleEntity(list: $list, userRank: $userRank)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomNobleEntityImpl &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            (identical(other.userRank, userRank) ||
                other.userRank == userRank));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_list), userRank);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomNobleEntityImplCopyWith<_$RoomNobleEntityImpl> get copyWith =>
      __$$RoomNobleEntityImplCopyWithImpl<_$RoomNobleEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomNobleEntityImplToJson(
      this,
    );
  }
}

abstract class _RoomNobleEntity implements RoomNobleEntity {
  const factory _RoomNobleEntity(
      {final List<UserRank>? list,
      final UserRank? userRank}) = _$RoomNobleEntityImpl;

  factory _RoomNobleEntity.fromJson(Map<String, dynamic> json) =
      _$RoomNobleEntityImpl.fromJson;

  @override
  List<UserRank>? get list;
  @override
  UserRank? get userRank;
  @override
  @JsonKey(ignore: true)
  _$$RoomNobleEntityImplCopyWith<_$RoomNobleEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserRank _$UserRankFromJson(Map<String, dynamic> json) {
  return _UserRank.fromJson(json);
}

/// @nodoc
mixin _$UserRank {
  String? get uid => throw _privateConstructorUsedError;
  String? get score => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  String? get diff => throw _privateConstructorUsedError;
  @JsonKey(name: 'diff_next')
  String? get diffNext => throw _privateConstructorUsedError;
  @JsonKey(name: 'diff_next_level')
  String? get diffNextLevel => throw _privateConstructorUsedError;
  String? get coinrank => throw _privateConstructorUsedError;
  String? get rank => throw _privateConstructorUsedError;
  @JsonKey(name: 'noble_level')
  String? get nobleLevel => throw _privateConstructorUsedError;
  String? get sex => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserRankCopyWith<UserRank> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserRankCopyWith<$Res> {
  factory $UserRankCopyWith(UserRank value, $Res Function(UserRank) then) =
      _$UserRankCopyWithImpl<$Res, UserRank>;
  @useResult
  $Res call(
      {String? uid,
      String? score,
      String? nickname,
      String? avatar,
      String? diff,
      @JsonKey(name: 'diff_next') String? diffNext,
      @JsonKey(name: 'diff_next_level') String? diffNextLevel,
      String? coinrank,
      String? rank,
      @JsonKey(name: 'noble_level') String? nobleLevel,
      String? sex});
}

/// @nodoc
class _$UserRankCopyWithImpl<$Res, $Val extends UserRank>
    implements $UserRankCopyWith<$Res> {
  _$UserRankCopyWithImpl(this._value, this._then);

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
    Object? diffNext = freezed,
    Object? diffNextLevel = freezed,
    Object? coinrank = freezed,
    Object? rank = freezed,
    Object? nobleLevel = freezed,
    Object? sex = freezed,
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
      diffNext: freezed == diffNext
          ? _value.diffNext
          : diffNext // ignore: cast_nullable_to_non_nullable
              as String?,
      diffNextLevel: freezed == diffNextLevel
          ? _value.diffNextLevel
          : diffNextLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      coinrank: freezed == coinrank
          ? _value.coinrank
          : coinrank // ignore: cast_nullable_to_non_nullable
              as String?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
      nobleLevel: freezed == nobleLevel
          ? _value.nobleLevel
          : nobleLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: freezed == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserRankImplCopyWith<$Res>
    implements $UserRankCopyWith<$Res> {
  factory _$$UserRankImplCopyWith(
          _$UserRankImpl value, $Res Function(_$UserRankImpl) then) =
      __$$UserRankImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? uid,
      String? score,
      String? nickname,
      String? avatar,
      String? diff,
      @JsonKey(name: 'diff_next') String? diffNext,
      @JsonKey(name: 'diff_next_level') String? diffNextLevel,
      String? coinrank,
      String? rank,
      @JsonKey(name: 'noble_level') String? nobleLevel,
      String? sex});
}

/// @nodoc
class __$$UserRankImplCopyWithImpl<$Res>
    extends _$UserRankCopyWithImpl<$Res, _$UserRankImpl>
    implements _$$UserRankImplCopyWith<$Res> {
  __$$UserRankImplCopyWithImpl(
      _$UserRankImpl _value, $Res Function(_$UserRankImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? score = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? diff = freezed,
    Object? diffNext = freezed,
    Object? diffNextLevel = freezed,
    Object? coinrank = freezed,
    Object? rank = freezed,
    Object? nobleLevel = freezed,
    Object? sex = freezed,
  }) {
    return _then(_$UserRankImpl(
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
      diffNext: freezed == diffNext
          ? _value.diffNext
          : diffNext // ignore: cast_nullable_to_non_nullable
              as String?,
      diffNextLevel: freezed == diffNextLevel
          ? _value.diffNextLevel
          : diffNextLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      coinrank: freezed == coinrank
          ? _value.coinrank
          : coinrank // ignore: cast_nullable_to_non_nullable
              as String?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
      nobleLevel: freezed == nobleLevel
          ? _value.nobleLevel
          : nobleLevel // ignore: cast_nullable_to_non_nullable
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
class _$UserRankImpl implements _UserRank {
  const _$UserRankImpl(
      {this.uid,
      this.score,
      this.nickname,
      this.avatar,
      this.diff,
      @JsonKey(name: 'diff_next') this.diffNext,
      @JsonKey(name: 'diff_next_level') this.diffNextLevel,
      this.coinrank,
      this.rank,
      @JsonKey(name: 'noble_level') this.nobleLevel,
      this.sex});

  factory _$UserRankImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserRankImplFromJson(json);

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
  @JsonKey(name: 'diff_next')
  final String? diffNext;
  @override
  @JsonKey(name: 'diff_next_level')
  final String? diffNextLevel;
  @override
  final String? coinrank;
  @override
  final String? rank;
  @override
  @JsonKey(name: 'noble_level')
  final String? nobleLevel;
  @override
  final String? sex;

  @override
  String toString() {
    return 'UserRank(uid: $uid, score: $score, nickname: $nickname, avatar: $avatar, diff: $diff, diffNext: $diffNext, diffNextLevel: $diffNextLevel, coinrank: $coinrank, rank: $rank, nobleLevel: $nobleLevel, sex: $sex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserRankImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.diff, diff) || other.diff == diff) &&
            (identical(other.diffNext, diffNext) ||
                other.diffNext == diffNext) &&
            (identical(other.diffNextLevel, diffNextLevel) ||
                other.diffNextLevel == diffNextLevel) &&
            (identical(other.coinrank, coinrank) ||
                other.coinrank == coinrank) &&
            (identical(other.rank, rank) || other.rank == rank) &&
            (identical(other.nobleLevel, nobleLevel) ||
                other.nobleLevel == nobleLevel) &&
            (identical(other.sex, sex) || other.sex == sex));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, uid, score, nickname, avatar,
      diff, diffNext, diffNextLevel, coinrank, rank, nobleLevel, sex);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserRankImplCopyWith<_$UserRankImpl> get copyWith =>
      __$$UserRankImplCopyWithImpl<_$UserRankImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserRankImplToJson(
      this,
    );
  }
}

abstract class _UserRank implements UserRank {
  const factory _UserRank(
      {final String? uid,
      final String? score,
      final String? nickname,
      final String? avatar,
      final String? diff,
      @JsonKey(name: 'diff_next') final String? diffNext,
      @JsonKey(name: 'diff_next_level') final String? diffNextLevel,
      final String? coinrank,
      final String? rank,
      @JsonKey(name: 'noble_level') final String? nobleLevel,
      final String? sex}) = _$UserRankImpl;

  factory _UserRank.fromJson(Map<String, dynamic> json) =
      _$UserRankImpl.fromJson;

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
  @JsonKey(name: 'diff_next')
  String? get diffNext;
  @override
  @JsonKey(name: 'diff_next_level')
  String? get diffNextLevel;
  @override
  String? get coinrank;
  @override
  String? get rank;
  @override
  @JsonKey(name: 'noble_level')
  String? get nobleLevel;
  @override
  String? get sex;
  @override
  @JsonKey(ignore: true)
  _$$UserRankImplCopyWith<_$UserRankImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
