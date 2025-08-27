// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rank_list_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RankListEntity _$RankListEntityFromJson(Map<String, dynamic> json) {
  return _RankListEntity.fromJson(json);
}

/// @nodoc
mixin _$RankListEntity {
  ListClass? get list => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RankListEntityCopyWith<RankListEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RankListEntityCopyWith<$Res> {
  factory $RankListEntityCopyWith(
          RankListEntity value, $Res Function(RankListEntity) then) =
      _$RankListEntityCopyWithImpl<$Res, RankListEntity>;
  @useResult
  $Res call({ListClass? list});

  $ListClassCopyWith<$Res>? get list;
}

/// @nodoc
class _$RankListEntityCopyWithImpl<$Res, $Val extends RankListEntity>
    implements $RankListEntityCopyWith<$Res> {
  _$RankListEntityCopyWithImpl(this._value, this._then);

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
              as ListClass?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ListClassCopyWith<$Res>? get list {
    if (_value.list == null) {
      return null;
    }

    return $ListClassCopyWith<$Res>(_value.list!, (value) {
      return _then(_value.copyWith(list: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RankListEntityImplCopyWith<$Res>
    implements $RankListEntityCopyWith<$Res> {
  factory _$$RankListEntityImplCopyWith(_$RankListEntityImpl value,
          $Res Function(_$RankListEntityImpl) then) =
      __$$RankListEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ListClass? list});

  @override
  $ListClassCopyWith<$Res>? get list;
}

/// @nodoc
class __$$RankListEntityImplCopyWithImpl<$Res>
    extends _$RankListEntityCopyWithImpl<$Res, _$RankListEntityImpl>
    implements _$$RankListEntityImplCopyWith<$Res> {
  __$$RankListEntityImplCopyWithImpl(
      _$RankListEntityImpl _value, $Res Function(_$RankListEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_$RankListEntityImpl(
      list: freezed == list
          ? _value.list
          : list // ignore: cast_nullable_to_non_nullable
              as ListClass?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RankListEntityImpl implements _RankListEntity {
  const _$RankListEntityImpl({this.list});

  factory _$RankListEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$RankListEntityImplFromJson(json);

  @override
  final ListClass? list;

  @override
  String toString() {
    return 'RankListEntity(list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RankListEntityImpl &&
            (identical(other.list, list) || other.list == list));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, list);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RankListEntityImplCopyWith<_$RankListEntityImpl> get copyWith =>
      __$$RankListEntityImplCopyWithImpl<_$RankListEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RankListEntityImplToJson(
      this,
    );
  }
}

abstract class _RankListEntity implements RankListEntity {
  const factory _RankListEntity({final ListClass? list}) = _$RankListEntityImpl;

  factory _RankListEntity.fromJson(Map<String, dynamic> json) =
      _$RankListEntityImpl.fromJson;

  @override
  ListClass? get list;
  @override
  @JsonKey(ignore: true)
  _$$RankListEntityImplCopyWith<_$RankListEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ListClass _$ListClassFromJson(Map<String, dynamic> json) {
  return _ListClass.fromJson(json);
}

/// @nodoc
mixin _$ListClass {
  List<Day>? get day => throw _privateConstructorUsedError;
  List<Day>? get week => throw _privateConstructorUsedError;
  List<Day>? get month => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ListClassCopyWith<ListClass> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListClassCopyWith<$Res> {
  factory $ListClassCopyWith(ListClass value, $Res Function(ListClass) then) =
      _$ListClassCopyWithImpl<$Res, ListClass>;
  @useResult
  $Res call({List<Day>? day, List<Day>? week, List<Day>? month});
}

/// @nodoc
class _$ListClassCopyWithImpl<$Res, $Val extends ListClass>
    implements $ListClassCopyWith<$Res> {
  _$ListClassCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = freezed,
    Object? week = freezed,
    Object? month = freezed,
  }) {
    return _then(_value.copyWith(
      day: freezed == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as List<Day>?,
      week: freezed == week
          ? _value.week
          : week // ignore: cast_nullable_to_non_nullable
              as List<Day>?,
      month: freezed == month
          ? _value.month
          : month // ignore: cast_nullable_to_non_nullable
              as List<Day>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListClassImplCopyWith<$Res>
    implements $ListClassCopyWith<$Res> {
  factory _$$ListClassImplCopyWith(
          _$ListClassImpl value, $Res Function(_$ListClassImpl) then) =
      __$$ListClassImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Day>? day, List<Day>? week, List<Day>? month});
}

/// @nodoc
class __$$ListClassImplCopyWithImpl<$Res>
    extends _$ListClassCopyWithImpl<$Res, _$ListClassImpl>
    implements _$$ListClassImplCopyWith<$Res> {
  __$$ListClassImplCopyWithImpl(
      _$ListClassImpl _value, $Res Function(_$ListClassImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = freezed,
    Object? week = freezed,
    Object? month = freezed,
  }) {
    return _then(_$ListClassImpl(
      day: freezed == day
          ? _value._day
          : day // ignore: cast_nullable_to_non_nullable
              as List<Day>?,
      week: freezed == week
          ? _value._week
          : week // ignore: cast_nullable_to_non_nullable
              as List<Day>?,
      month: freezed == month
          ? _value._month
          : month // ignore: cast_nullable_to_non_nullable
              as List<Day>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListClassImpl implements _ListClass {
  const _$ListClassImpl(
      {final List<Day>? day, final List<Day>? week, final List<Day>? month})
      : _day = day,
        _week = week,
        _month = month;

  factory _$ListClassImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListClassImplFromJson(json);

  final List<Day>? _day;
  @override
  List<Day>? get day {
    final value = _day;
    if (value == null) return null;
    if (_day is EqualUnmodifiableListView) return _day;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<Day>? _week;
  @override
  List<Day>? get week {
    final value = _week;
    if (value == null) return null;
    if (_week is EqualUnmodifiableListView) return _week;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<Day>? _month;
  @override
  List<Day>? get month {
    final value = _month;
    if (value == null) return null;
    if (_month is EqualUnmodifiableListView) return _month;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ListClass(day: $day, week: $week, month: $month)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListClassImpl &&
            const DeepCollectionEquality().equals(other._day, _day) &&
            const DeepCollectionEquality().equals(other._week, _week) &&
            const DeepCollectionEquality().equals(other._month, _month));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_day),
      const DeepCollectionEquality().hash(_week),
      const DeepCollectionEquality().hash(_month));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ListClassImplCopyWith<_$ListClassImpl> get copyWith =>
      __$$ListClassImplCopyWithImpl<_$ListClassImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListClassImplToJson(
      this,
    );
  }
}

abstract class _ListClass implements ListClass {
  const factory _ListClass(
      {final List<Day>? day,
      final List<Day>? week,
      final List<Day>? month}) = _$ListClassImpl;

  factory _ListClass.fromJson(Map<String, dynamic> json) =
      _$ListClassImpl.fromJson;

  @override
  List<Day>? get day;
  @override
  List<Day>? get week;
  @override
  List<Day>? get month;
  @override
  @JsonKey(ignore: true)
  _$$ListClassImplCopyWith<_$ListClassImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Day _$DayFromJson(Map<String, dynamic> json) {
  return _Day.fromJson(json);
}

/// @nodoc
mixin _$Day {
  String? get uid => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get sex => throw _privateConstructorUsedError;
  String? get rank => throw _privateConstructorUsedError;
  String? get coinrank => throw _privateConstructorUsedError;
  String? get gap => throw _privateConstructorUsedError;
  @JsonKey(name: 'noble_level')
  String? get nobleLevel => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DayCopyWith<Day> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DayCopyWith<$Res> {
  factory $DayCopyWith(Day value, $Res Function(Day) then) =
      _$DayCopyWithImpl<$Res, Day>;
  @useResult
  $Res call(
      {String? uid,
      String? avatar,
      String? nickname,
      String? sex,
      String? rank,
      String? coinrank,
      String? gap,
      @JsonKey(name: 'noble_level') String? nobleLevel});
}

/// @nodoc
class _$DayCopyWithImpl<$Res, $Val extends Day> implements $DayCopyWith<$Res> {
  _$DayCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? avatar = freezed,
    Object? nickname = freezed,
    Object? sex = freezed,
    Object? rank = freezed,
    Object? coinrank = freezed,
    Object? gap = freezed,
    Object? nobleLevel = freezed,
  }) {
    return _then(_value.copyWith(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: freezed == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as String?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
      coinrank: freezed == coinrank
          ? _value.coinrank
          : coinrank // ignore: cast_nullable_to_non_nullable
              as String?,
      gap: freezed == gap
          ? _value.gap
          : gap // ignore: cast_nullable_to_non_nullable
              as String?,
      nobleLevel: freezed == nobleLevel
          ? _value.nobleLevel
          : nobleLevel // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DayImplCopyWith<$Res> implements $DayCopyWith<$Res> {
  factory _$$DayImplCopyWith(_$DayImpl value, $Res Function(_$DayImpl) then) =
      __$$DayImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? uid,
      String? avatar,
      String? nickname,
      String? sex,
      String? rank,
      String? coinrank,
      String? gap,
      @JsonKey(name: 'noble_level') String? nobleLevel});
}

/// @nodoc
class __$$DayImplCopyWithImpl<$Res> extends _$DayCopyWithImpl<$Res, _$DayImpl>
    implements _$$DayImplCopyWith<$Res> {
  __$$DayImplCopyWithImpl(_$DayImpl _value, $Res Function(_$DayImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? avatar = freezed,
    Object? nickname = freezed,
    Object? sex = freezed,
    Object? rank = freezed,
    Object? coinrank = freezed,
    Object? gap = freezed,
    Object? nobleLevel = freezed,
  }) {
    return _then(_$DayImpl(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: freezed == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as String?,
      rank: freezed == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String?,
      coinrank: freezed == coinrank
          ? _value.coinrank
          : coinrank // ignore: cast_nullable_to_non_nullable
              as String?,
      gap: freezed == gap
          ? _value.gap
          : gap // ignore: cast_nullable_to_non_nullable
              as String?,
      nobleLevel: freezed == nobleLevel
          ? _value.nobleLevel
          : nobleLevel // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DayImpl implements _Day {
  const _$DayImpl(
      {this.uid,
      this.avatar,
      this.nickname,
      this.sex,
      this.rank,
      this.coinrank,
      this.gap,
      @JsonKey(name: 'noble_level') this.nobleLevel});

  factory _$DayImpl.fromJson(Map<String, dynamic> json) =>
      _$$DayImplFromJson(json);

  @override
  final String? uid;
  @override
  final String? avatar;
  @override
  final String? nickname;
  @override
  final String? sex;
  @override
  final String? rank;
  @override
  final String? coinrank;
  @override
  final String? gap;
  @override
  @JsonKey(name: 'noble_level')
  final String? nobleLevel;

  @override
  String toString() {
    return 'Day(uid: $uid, avatar: $avatar, nickname: $nickname, sex: $sex, rank: $rank, coinrank: $coinrank, gap: $gap, nobleLevel: $nobleLevel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DayImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.sex, sex) || other.sex == sex) &&
            (identical(other.rank, rank) || other.rank == rank) &&
            (identical(other.coinrank, coinrank) ||
                other.coinrank == coinrank) &&
            (identical(other.gap, gap) || other.gap == gap) &&
            (identical(other.nobleLevel, nobleLevel) ||
                other.nobleLevel == nobleLevel));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, uid, avatar, nickname, sex, rank, coinrank, gap, nobleLevel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DayImplCopyWith<_$DayImpl> get copyWith =>
      __$$DayImplCopyWithImpl<_$DayImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DayImplToJson(
      this,
    );
  }
}

abstract class _Day implements Day {
  const factory _Day(
      {final String? uid,
      final String? avatar,
      final String? nickname,
      final String? sex,
      final String? rank,
      final String? coinrank,
      final String? gap,
      @JsonKey(name: 'noble_level') final String? nobleLevel}) = _$DayImpl;

  factory _Day.fromJson(Map<String, dynamic> json) = _$DayImpl.fromJson;

  @override
  String? get uid;
  @override
  String? get avatar;
  @override
  String? get nickname;
  @override
  String? get sex;
  @override
  String? get rank;
  @override
  String? get coinrank;
  @override
  String? get gap;
  @override
  @JsonKey(name: 'noble_level')
  String? get nobleLevel;
  @override
  @JsonKey(ignore: true)
  _$$DayImplCopyWith<_$DayImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
