// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sc_list_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ScListEntity _$ScListEntityFromJson(Map<String, dynamic> json) {
  return _ScListEntity.fromJson(json);
}

/// @nodoc
mixin _$ScListEntity {
  String? get status => throw _privateConstructorUsedError;
  List<Config>? get config => throw _privateConstructorUsedError;
  String? get rule => throw _privateConstructorUsedError;
  String? get money => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ScListEntityCopyWith<ScListEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScListEntityCopyWith<$Res> {
  factory $ScListEntityCopyWith(
          ScListEntity value, $Res Function(ScListEntity) then) =
      _$ScListEntityCopyWithImpl<$Res, ScListEntity>;
  @useResult
  $Res call(
      {String? status, List<Config>? config, String? rule, String? money});
}

/// @nodoc
class _$ScListEntityCopyWithImpl<$Res, $Val extends ScListEntity>
    implements $ScListEntityCopyWith<$Res> {
  _$ScListEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? config = freezed,
    Object? rule = freezed,
    Object? money = freezed,
  }) {
    return _then(_value.copyWith(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      config: freezed == config
          ? _value.config
          : config // ignore: cast_nullable_to_non_nullable
              as List<Config>?,
      rule: freezed == rule
          ? _value.rule
          : rule // ignore: cast_nullable_to_non_nullable
              as String?,
      money: freezed == money
          ? _value.money
          : money // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ScListEntityImplCopyWith<$Res>
    implements $ScListEntityCopyWith<$Res> {
  factory _$$ScListEntityImplCopyWith(
          _$ScListEntityImpl value, $Res Function(_$ScListEntityImpl) then) =
      __$$ScListEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? status, List<Config>? config, String? rule, String? money});
}

/// @nodoc
class __$$ScListEntityImplCopyWithImpl<$Res>
    extends _$ScListEntityCopyWithImpl<$Res, _$ScListEntityImpl>
    implements _$$ScListEntityImplCopyWith<$Res> {
  __$$ScListEntityImplCopyWithImpl(
      _$ScListEntityImpl _value, $Res Function(_$ScListEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? config = freezed,
    Object? rule = freezed,
    Object? money = freezed,
  }) {
    return _then(_$ScListEntityImpl(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      config: freezed == config
          ? _value._config
          : config // ignore: cast_nullable_to_non_nullable
              as List<Config>?,
      rule: freezed == rule
          ? _value.rule
          : rule // ignore: cast_nullable_to_non_nullable
              as String?,
      money: freezed == money
          ? _value.money
          : money // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ScListEntityImpl implements _ScListEntity {
  const _$ScListEntityImpl(
      {this.status, final List<Config>? config, this.rule, this.money})
      : _config = config;

  factory _$ScListEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$ScListEntityImplFromJson(json);

  @override
  final String? status;
  final List<Config>? _config;
  @override
  List<Config>? get config {
    final value = _config;
    if (value == null) return null;
    if (_config is EqualUnmodifiableListView) return _config;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? rule;
  @override
  final String? money;

  @override
  String toString() {
    return 'ScListEntity(status: $status, config: $config, rule: $rule, money: $money)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScListEntityImpl &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._config, _config) &&
            (identical(other.rule, rule) || other.rule == rule) &&
            (identical(other.money, money) || other.money == money));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(_config), rule, money);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ScListEntityImplCopyWith<_$ScListEntityImpl> get copyWith =>
      __$$ScListEntityImplCopyWithImpl<_$ScListEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ScListEntityImplToJson(
      this,
    );
  }
}

abstract class _ScListEntity implements ScListEntity {
  const factory _ScListEntity(
      {final String? status,
      final List<Config>? config,
      final String? rule,
      final String? money}) = _$ScListEntityImpl;

  factory _ScListEntity.fromJson(Map<String, dynamic> json) =
      _$ScListEntityImpl.fromJson;

  @override
  String? get status;
  @override
  List<Config>? get config;
  @override
  String? get rule;
  @override
  String? get money;
  @override
  @JsonKey(ignore: true)
  _$$ScListEntityImplCopyWith<_$ScListEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Config _$ConfigFromJson(Map<String, dynamic> json) {
  return _Config.fromJson(json);
}

/// @nodoc
mixin _$Config {
  String? get money => throw _privateConstructorUsedError;
  List<Award>? get award => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ConfigCopyWith<Config> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConfigCopyWith<$Res> {
  factory $ConfigCopyWith(Config value, $Res Function(Config) then) =
      _$ConfigCopyWithImpl<$Res, Config>;
  @useResult
  $Res call({String? money, List<Award>? award});
}

/// @nodoc
class _$ConfigCopyWithImpl<$Res, $Val extends Config>
    implements $ConfigCopyWith<$Res> {
  _$ConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? money = freezed,
    Object? award = freezed,
  }) {
    return _then(_value.copyWith(
      money: freezed == money
          ? _value.money
          : money // ignore: cast_nullable_to_non_nullable
              as String?,
      award: freezed == award
          ? _value.award
          : award // ignore: cast_nullable_to_non_nullable
              as List<Award>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ConfigImplCopyWith<$Res> implements $ConfigCopyWith<$Res> {
  factory _$$ConfigImplCopyWith(
          _$ConfigImpl value, $Res Function(_$ConfigImpl) then) =
      __$$ConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? money, List<Award>? award});
}

/// @nodoc
class __$$ConfigImplCopyWithImpl<$Res>
    extends _$ConfigCopyWithImpl<$Res, _$ConfigImpl>
    implements _$$ConfigImplCopyWith<$Res> {
  __$$ConfigImplCopyWithImpl(
      _$ConfigImpl _value, $Res Function(_$ConfigImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? money = freezed,
    Object? award = freezed,
  }) {
    return _then(_$ConfigImpl(
      money: freezed == money
          ? _value.money
          : money // ignore: cast_nullable_to_non_nullable
              as String?,
      award: freezed == award
          ? _value._award
          : award // ignore: cast_nullable_to_non_nullable
              as List<Award>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ConfigImpl implements _Config {
  const _$ConfigImpl({this.money, final List<Award>? award}) : _award = award;

  factory _$ConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConfigImplFromJson(json);

  @override
  final String? money;
  final List<Award>? _award;
  @override
  List<Award>? get award {
    final value = _award;
    if (value == null) return null;
    if (_award is EqualUnmodifiableListView) return _award;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Config(money: $money, award: $award)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConfigImpl &&
            (identical(other.money, money) || other.money == money) &&
            const DeepCollectionEquality().equals(other._award, _award));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, money, const DeepCollectionEquality().hash(_award));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ConfigImplCopyWith<_$ConfigImpl> get copyWith =>
      __$$ConfigImplCopyWithImpl<_$ConfigImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ConfigImplToJson(
      this,
    );
  }
}

abstract class _Config implements Config {
  const factory _Config({final String? money, final List<Award>? award}) =
      _$ConfigImpl;

  factory _Config.fromJson(Map<String, dynamic> json) = _$ConfigImpl.fromJson;

  @override
  String? get money;
  @override
  List<Award>? get award;
  @override
  @JsonKey(ignore: true)
  _$$ConfigImplCopyWith<_$ConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Award _$AwardFromJson(Map<String, dynamic> json) {
  return _Award.fromJson(json);
}

/// @nodoc
mixin _$Award {
  String? get id => throw _privateConstructorUsedError;
  String? get func => throw _privateConstructorUsedError;
  String? get expire => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get pic => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AwardCopyWith<Award> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AwardCopyWith<$Res> {
  factory $AwardCopyWith(Award value, $Res Function(Award) then) =
      _$AwardCopyWithImpl<$Res, Award>;
  @useResult
  $Res call(
      {String? id, String? func, String? expire, String? name, String? pic});
}

/// @nodoc
class _$AwardCopyWithImpl<$Res, $Val extends Award>
    implements $AwardCopyWith<$Res> {
  _$AwardCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? func = freezed,
    Object? expire = freezed,
    Object? name = freezed,
    Object? pic = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      func: freezed == func
          ? _value.func
          : func // ignore: cast_nullable_to_non_nullable
              as String?,
      expire: freezed == expire
          ? _value.expire
          : expire // ignore: cast_nullable_to_non_nullable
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
abstract class _$$AwardImplCopyWith<$Res> implements $AwardCopyWith<$Res> {
  factory _$$AwardImplCopyWith(
          _$AwardImpl value, $Res Function(_$AwardImpl) then) =
      __$$AwardImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id, String? func, String? expire, String? name, String? pic});
}

/// @nodoc
class __$$AwardImplCopyWithImpl<$Res>
    extends _$AwardCopyWithImpl<$Res, _$AwardImpl>
    implements _$$AwardImplCopyWith<$Res> {
  __$$AwardImplCopyWithImpl(
      _$AwardImpl _value, $Res Function(_$AwardImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? func = freezed,
    Object? expire = freezed,
    Object? name = freezed,
    Object? pic = freezed,
  }) {
    return _then(_$AwardImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      func: freezed == func
          ? _value.func
          : func // ignore: cast_nullable_to_non_nullable
              as String?,
      expire: freezed == expire
          ? _value.expire
          : expire // ignore: cast_nullable_to_non_nullable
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
class _$AwardImpl implements _Award {
  const _$AwardImpl({this.id, this.func, this.expire, this.name, this.pic});

  factory _$AwardImpl.fromJson(Map<String, dynamic> json) =>
      _$$AwardImplFromJson(json);

  @override
  final String? id;
  @override
  final String? func;
  @override
  final String? expire;
  @override
  final String? name;
  @override
  final String? pic;

  @override
  String toString() {
    return 'Award(id: $id, func: $func, expire: $expire, name: $name, pic: $pic)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AwardImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.func, func) || other.func == func) &&
            (identical(other.expire, expire) || other.expire == expire) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.pic, pic) || other.pic == pic));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, func, expire, name, pic);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AwardImplCopyWith<_$AwardImpl> get copyWith =>
      __$$AwardImplCopyWithImpl<_$AwardImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AwardImplToJson(
      this,
    );
  }
}

abstract class _Award implements Award {
  const factory _Award(
      {final String? id,
      final String? func,
      final String? expire,
      final String? name,
      final String? pic}) = _$AwardImpl;

  factory _Award.fromJson(Map<String, dynamic> json) = _$AwardImpl.fromJson;

  @override
  String? get id;
  @override
  String? get func;
  @override
  String? get expire;
  @override
  String? get name;
  @override
  String? get pic;
  @override
  @JsonKey(ignore: true)
  _$$AwardImplCopyWith<_$AwardImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
