// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'online_list_rank_user_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OnlineListRankUserEntity _$OnlineListRankUserEntityFromJson(
    Map<String, dynamic> json) {
  return _OnlineListRankUserEntity.fromJson(json);
}

/// @nodoc
mixin _$OnlineListRankUserEntity {
  List<ListElement>? get list => throw _privateConstructorUsedError;
  UserRank? get userRank => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OnlineListRankUserEntityCopyWith<OnlineListRankUserEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnlineListRankUserEntityCopyWith<$Res> {
  factory $OnlineListRankUserEntityCopyWith(OnlineListRankUserEntity value,
          $Res Function(OnlineListRankUserEntity) then) =
      _$OnlineListRankUserEntityCopyWithImpl<$Res, OnlineListRankUserEntity>;
  @useResult
  $Res call({List<ListElement>? list, UserRank? userRank});

  $UserRankCopyWith<$Res>? get userRank;
}

/// @nodoc
class _$OnlineListRankUserEntityCopyWithImpl<$Res,
        $Val extends OnlineListRankUserEntity>
    implements $OnlineListRankUserEntityCopyWith<$Res> {
  _$OnlineListRankUserEntityCopyWithImpl(this._value, this._then);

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
              as List<ListElement>?,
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
abstract class _$$OnlineListRankUserEntityImplCopyWith<$Res>
    implements $OnlineListRankUserEntityCopyWith<$Res> {
  factory _$$OnlineListRankUserEntityImplCopyWith(
          _$OnlineListRankUserEntityImpl value,
          $Res Function(_$OnlineListRankUserEntityImpl) then) =
      __$$OnlineListRankUserEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ListElement>? list, UserRank? userRank});

  @override
  $UserRankCopyWith<$Res>? get userRank;
}

/// @nodoc
class __$$OnlineListRankUserEntityImplCopyWithImpl<$Res>
    extends _$OnlineListRankUserEntityCopyWithImpl<$Res,
        _$OnlineListRankUserEntityImpl>
    implements _$$OnlineListRankUserEntityImplCopyWith<$Res> {
  __$$OnlineListRankUserEntityImplCopyWithImpl(
      _$OnlineListRankUserEntityImpl _value,
      $Res Function(_$OnlineListRankUserEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
    Object? userRank = freezed,
  }) {
    return _then(_$OnlineListRankUserEntityImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ListElement>?,
      userRank: freezed == userRank
          ? _value.userRank
          : userRank // ignore: cast_nullable_to_non_nullable
              as UserRank?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OnlineListRankUserEntityImpl implements _OnlineListRankUserEntity {
  const _$OnlineListRankUserEntityImpl(
      {final List<ListElement>? list, this.userRank})
      : _list = list;

  factory _$OnlineListRankUserEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$OnlineListRankUserEntityImplFromJson(json);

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
  final UserRank? userRank;

  @override
  String toString() {
    return 'OnlineListRankUserEntity(list: $list, userRank: $userRank)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnlineListRankUserEntityImpl &&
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
  _$$OnlineListRankUserEntityImplCopyWith<_$OnlineListRankUserEntityImpl>
      get copyWith => __$$OnlineListRankUserEntityImplCopyWithImpl<
          _$OnlineListRankUserEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OnlineListRankUserEntityImplToJson(
      this,
    );
  }
}

abstract class _OnlineListRankUserEntity implements OnlineListRankUserEntity {
  const factory _OnlineListRankUserEntity(
      {final List<ListElement>? list,
      final UserRank? userRank}) = _$OnlineListRankUserEntityImpl;

  factory _OnlineListRankUserEntity.fromJson(Map<String, dynamic> json) =
      _$OnlineListRankUserEntityImpl.fromJson;

  @override
  List<ListElement>? get list;
  @override
  UserRank? get userRank;
  @override
  @JsonKey(ignore: true)
  _$$OnlineListRankUserEntityImplCopyWith<_$OnlineListRankUserEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ListElement _$ListElementFromJson(Map<String, dynamic> json) {
  return _ListElement.fromJson(json);
}

/// @nodoc
mixin _$ListElement {
  String? get rid => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  Object? get sex => throw _privateConstructorUsedError;
  String? get coinrank => throw _privateConstructorUsedError;
  int? get score => throw _privateConstructorUsedError;
  String? get rank => throw _privateConstructorUsedError;
  int? get nobleLevel => throw _privateConstructorUsedError;
  int? get wealthLevel => throw _privateConstructorUsedError;
  int? get charmLevel => throw _privateConstructorUsedError;
  String? get country => throw _privateConstructorUsedError;
  String? get countryCode => throw _privateConstructorUsedError;
  String? get role => throw _privateConstructorUsedError;
  String? get danaId => throw _privateConstructorUsedError;
  List<MedalModel>? get medals => throw _privateConstructorUsedError;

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
      String? uid,
      String? nickname,
      String? avatar,
      Object? sex,
      String? coinrank,
      int? score,
      String? rank,
      int? nobleLevel,
      int? wealthLevel,
      int? charmLevel,
      String? country,
      String? countryCode,
      String? role,
      String? danaId,
      List<MedalModel>? medals});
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
    Object? uid = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? sex = freezed,
    Object? coinrank = freezed,
    Object? score = freezed,
    Object? rank = freezed,
    Object? nobleLevel = freezed,
    Object? wealthLevel = freezed,
    Object? charmLevel = freezed,
    Object? country = freezed,
    Object? countryCode = freezed,
    Object? role = freezed,
    Object? danaId = freezed,
    Object? medals = freezed,
  }) {
    return _then(_value.copyWith(
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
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
      sex: freezed == sex ? _value.sex : sex,
      coinrank: freezed == coinrank
          ? _value.coinrank
          : coinrank // ignore: cast_nullable_to_non_nullable
              as String?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
      nobleLevel: freezed == nobleLevel
          ? _value.nobleLevel
          : nobleLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      wealthLevel: freezed == wealthLevel
          ? _value.wealthLevel
          : wealthLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      charmLevel: freezed == charmLevel
          ? _value.charmLevel
          : charmLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      country: freezed == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      countryCode: freezed == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String?,
      danaId: freezed == danaId
          ? _value.danaId
          : danaId // ignore: cast_nullable_to_non_nullable
              as String?,
      medals: freezed == medals
          ? _value.medals
          : medals // ignore: cast_nullable_to_non_nullable
              as List<MedalModel>?,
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
      String? uid,
      String? nickname,
      String? avatar,
      Object? sex,
      String? coinrank,
      int? score,
      String? rank,
      int? nobleLevel,
      int? wealthLevel,
      int? charmLevel,
      String? country,
      String? countryCode,
      String? role,
      String? danaId,
      List<MedalModel>? medals});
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
    Object? uid = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? sex = freezed,
    Object? coinrank = freezed,
    Object? score = freezed,
    Object? rank = freezed,
    Object? nobleLevel = freezed,
    Object? wealthLevel = freezed,
    Object? charmLevel = freezed,
    Object? country = freezed,
    Object? countryCode = freezed,
    Object? role = freezed,
    Object? danaId = freezed,
    Object? medals = freezed,
  }) {
    return _then(_$ListElementImpl(
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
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
      sex: freezed == sex ? _value.sex : sex,
      coinrank: freezed == coinrank
          ? _value.coinrank
          : coinrank // ignore: cast_nullable_to_non_nullable
              as String?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
      nobleLevel: freezed == nobleLevel
          ? _value.nobleLevel
          : nobleLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      wealthLevel: freezed == wealthLevel
          ? _value.wealthLevel
          : wealthLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      charmLevel: freezed == charmLevel
          ? _value.charmLevel
          : charmLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      country: freezed == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      countryCode: freezed == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String?,
      danaId: freezed == danaId
          ? _value.danaId
          : danaId // ignore: cast_nullable_to_non_nullable
              as String?,
      medals: freezed == medals
          ? _value._medals
          : medals // ignore: cast_nullable_to_non_nullable
              as List<MedalModel>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListElementImpl implements _ListElement {
  const _$ListElementImpl(
      {this.rid,
      this.uid,
      this.nickname,
      this.avatar,
      this.sex,
      this.coinrank,
      this.score,
      this.rank,
      this.nobleLevel,
      this.wealthLevel,
      this.charmLevel,
      this.country,
      this.countryCode,
      this.role,
      this.danaId,
      final List<MedalModel>? medals})
      : _medals = medals;

  factory _$ListElementImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListElementImplFromJson(json);

  @override
  final String? rid;
  @override
  final String? uid;
  @override
  final String? nickname;
  @override
  final String? avatar;
  @override
  final Object? sex;
  @override
  final String? coinrank;
  @override
  final int? score;
  @override
  final String? rank;
  @override
  final int? nobleLevel;
  @override
  final int? wealthLevel;
  @override
  final int? charmLevel;
  @override
  final String? country;
  @override
  final String? countryCode;
  @override
  final String? role;
  @override
  final String? danaId;
  final List<MedalModel>? _medals;
  @override
  List<MedalModel>? get medals {
    final value = _medals;
    if (value == null) return null;
    if (_medals is EqualUnmodifiableListView) return _medals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ListElement(rid: $rid, uid: $uid, nickname: $nickname, avatar: $avatar, sex: $sex, coinrank: $coinrank, score: $score, rank: $rank, nobleLevel: $nobleLevel, wealthLevel: $wealthLevel, charmLevel: $charmLevel, country: $country, countryCode: $countryCode, role: $role, danaId: $danaId, medals: $medals)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListElementImpl &&
            (identical(other.rid, rid) || other.rid == rid) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            const DeepCollectionEquality().equals(other.sex, sex) &&
            (identical(other.coinrank, coinrank) ||
                other.coinrank == coinrank) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.rank, rank) || other.rank == rank) &&
            (identical(other.nobleLevel, nobleLevel) ||
                other.nobleLevel == nobleLevel) &&
            (identical(other.wealthLevel, wealthLevel) ||
                other.wealthLevel == wealthLevel) &&
            (identical(other.charmLevel, charmLevel) ||
                other.charmLevel == charmLevel) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.danaId, danaId) || other.danaId == danaId) &&
            const DeepCollectionEquality().equals(other._medals, _medals));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      rid,
      uid,
      nickname,
      avatar,
      const DeepCollectionEquality().hash(sex),
      coinrank,
      score,
      rank,
      nobleLevel,
      wealthLevel,
      charmLevel,
      country,
      countryCode,
      role,
      danaId,
      const DeepCollectionEquality().hash(_medals));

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
      final String? uid,
      final String? nickname,
      final String? avatar,
      final Object? sex,
      final String? coinrank,
      final int? score,
      final String? rank,
      final int? nobleLevel,
      final int? wealthLevel,
      final int? charmLevel,
      final String? country,
      final String? countryCode,
      final String? role,
      final String? danaId,
      final List<MedalModel>? medals}) = _$ListElementImpl;

  factory _ListElement.fromJson(Map<String, dynamic> json) =
      _$ListElementImpl.fromJson;

  @override
  String? get rid;
  @override
  String? get uid;
  @override
  String? get nickname;
  @override
  String? get avatar;
  @override
  Object? get sex;
  @override
  String? get coinrank;
  @override
  int? get score;
  @override
  String? get rank;
  @override
  int? get nobleLevel;
  @override
  int? get wealthLevel;
  @override
  int? get charmLevel;
  @override
  String? get country;
  @override
  String? get countryCode;
  @override
  String? get role;
  @override
  String? get danaId;
  @override
  List<MedalModel>? get medals;
  @override
  @JsonKey(ignore: true)
  _$$ListElementImplCopyWith<_$ListElementImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserRank _$UserRankFromJson(Map<String, dynamic> json) {
  return _UserRank.fromJson(json);
}

/// @nodoc
mixin _$UserRank {
  String? get rid => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  Object? get sex => throw _privateConstructorUsedError;
  String? get coinrank => throw _privateConstructorUsedError;
  int? get score => throw _privateConstructorUsedError;
  String? get rank => throw _privateConstructorUsedError;
  String? get diff => throw _privateConstructorUsedError;
  int? get nobleLevel => throw _privateConstructorUsedError;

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
      {String? rid,
      String? uid,
      String? nickname,
      String? avatar,
      Object? sex,
      String? coinrank,
      int? score,
      String? rank,
      String? diff,
      int? nobleLevel});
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
    Object? rid = freezed,
    Object? uid = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? sex = freezed,
    Object? coinrank = freezed,
    Object? score = freezed,
    Object? rank = freezed,
    Object? diff = freezed,
    Object? nobleLevel = freezed,
  }) {
    return _then(_value.copyWith(
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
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
      sex: freezed == sex ? _value.sex : sex,
      coinrank: freezed == coinrank
          ? _value.coinrank
          : coinrank // ignore: cast_nullable_to_non_nullable
              as String?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
      diff: freezed == diff
          ? _value.diff
          : diff // ignore: cast_nullable_to_non_nullable
              as String?,
      nobleLevel: freezed == nobleLevel
          ? _value.nobleLevel
          : nobleLevel // ignore: cast_nullable_to_non_nullable
              as int?,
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
      {String? rid,
      String? uid,
      String? nickname,
      String? avatar,
      Object? sex,
      String? coinrank,
      int? score,
      String? rank,
      String? diff,
      int? nobleLevel});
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
    Object? rid = freezed,
    Object? uid = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? sex = freezed,
    Object? coinrank = freezed,
    Object? score = freezed,
    Object? rank = freezed,
    Object? diff = freezed,
    Object? nobleLevel = freezed,
  }) {
    return _then(_$UserRankImpl(
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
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
      sex: freezed == sex ? _value.sex : sex,
      coinrank: freezed == coinrank
          ? _value.coinrank
          : coinrank // ignore: cast_nullable_to_non_nullable
              as String?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
      diff: freezed == diff
          ? _value.diff
          : diff // ignore: cast_nullable_to_non_nullable
              as String?,
      nobleLevel: freezed == nobleLevel
          ? _value.nobleLevel
          : nobleLevel // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserRankImpl implements _UserRank {
  const _$UserRankImpl(
      {this.rid,
      this.uid,
      this.nickname,
      this.avatar,
      this.sex,
      this.coinrank,
      this.score,
      this.rank,
      this.diff,
      this.nobleLevel});

  factory _$UserRankImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserRankImplFromJson(json);

  @override
  final String? rid;
  @override
  final String? uid;
  @override
  final String? nickname;
  @override
  final String? avatar;
  @override
  final Object? sex;
  @override
  final String? coinrank;
  @override
  final int? score;
  @override
  final String? rank;
  @override
  final String? diff;
  @override
  final int? nobleLevel;

  @override
  String toString() {
    return 'UserRank(rid: $rid, uid: $uid, nickname: $nickname, avatar: $avatar, sex: $sex, coinrank: $coinrank, score: $score, rank: $rank, diff: $diff, nobleLevel: $nobleLevel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserRankImpl &&
            (identical(other.rid, rid) || other.rid == rid) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            const DeepCollectionEquality().equals(other.sex, sex) &&
            (identical(other.coinrank, coinrank) ||
                other.coinrank == coinrank) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.rank, rank) || other.rank == rank) &&
            (identical(other.diff, diff) || other.diff == diff) &&
            (identical(other.nobleLevel, nobleLevel) ||
                other.nobleLevel == nobleLevel));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      rid,
      uid,
      nickname,
      avatar,
      const DeepCollectionEquality().hash(sex),
      coinrank,
      score,
      rank,
      diff,
      nobleLevel);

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
      {final String? rid,
      final String? uid,
      final String? nickname,
      final String? avatar,
      final Object? sex,
      final String? coinrank,
      final int? score,
      final String? rank,
      final String? diff,
      final int? nobleLevel}) = _$UserRankImpl;

  factory _UserRank.fromJson(Map<String, dynamic> json) =
      _$UserRankImpl.fromJson;

  @override
  String? get rid;
  @override
  String? get uid;
  @override
  String? get nickname;
  @override
  String? get avatar;
  @override
  Object? get sex;
  @override
  String? get coinrank;
  @override
  int? get score;
  @override
  String? get rank;
  @override
  String? get diff;
  @override
  int? get nobleLevel;
  @override
  @JsonKey(ignore: true)
  _$$UserRankImplCopyWith<_$UserRankImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
