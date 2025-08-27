// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mine_noble_config_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MineNobleConfigEntity _$MineNobleConfigEntityFromJson(
    Map<String, dynamic> json) {
  return _MineNobleConfigEntity.fromJson(json);
}

/// @nodoc
mixin _$MineNobleConfigEntity {
  List<ListElement>? get list => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MineNobleConfigEntityCopyWith<MineNobleConfigEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MineNobleConfigEntityCopyWith<$Res> {
  factory $MineNobleConfigEntityCopyWith(MineNobleConfigEntity value,
          $Res Function(MineNobleConfigEntity) then) =
      _$MineNobleConfigEntityCopyWithImpl<$Res, MineNobleConfigEntity>;
  @useResult
  $Res call({List<ListElement>? list});
}

/// @nodoc
class _$MineNobleConfigEntityCopyWithImpl<$Res,
        $Val extends MineNobleConfigEntity>
    implements $MineNobleConfigEntityCopyWith<$Res> {
  _$MineNobleConfigEntityCopyWithImpl(this._value, this._then);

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
abstract class _$$MineNobleConfigEntityImplCopyWith<$Res>
    implements $MineNobleConfigEntityCopyWith<$Res> {
  factory _$$MineNobleConfigEntityImplCopyWith(
          _$MineNobleConfigEntityImpl value,
          $Res Function(_$MineNobleConfigEntityImpl) then) =
      __$$MineNobleConfigEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ListElement>? list});
}

/// @nodoc
class __$$MineNobleConfigEntityImplCopyWithImpl<$Res>
    extends _$MineNobleConfigEntityCopyWithImpl<$Res,
        _$MineNobleConfigEntityImpl>
    implements _$$MineNobleConfigEntityImplCopyWith<$Res> {
  __$$MineNobleConfigEntityImplCopyWithImpl(_$MineNobleConfigEntityImpl _value,
      $Res Function(_$MineNobleConfigEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_$MineNobleConfigEntityImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ListElement>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MineNobleConfigEntityImpl implements _MineNobleConfigEntity {
  const _$MineNobleConfigEntityImpl({final List<ListElement>? list})
      : _list = list;

  factory _$MineNobleConfigEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$MineNobleConfigEntityImplFromJson(json);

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
    return 'MineNobleConfigEntity(list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MineNobleConfigEntityImpl &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MineNobleConfigEntityImplCopyWith<_$MineNobleConfigEntityImpl>
      get copyWith => __$$MineNobleConfigEntityImplCopyWithImpl<
          _$MineNobleConfigEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MineNobleConfigEntityImplToJson(
      this,
    );
  }
}

abstract class _MineNobleConfigEntity implements MineNobleConfigEntity {
  const factory _MineNobleConfigEntity({final List<ListElement>? list}) =
      _$MineNobleConfigEntityImpl;

  factory _MineNobleConfigEntity.fromJson(Map<String, dynamic> json) =
      _$MineNobleConfigEntityImpl.fromJson;

  @override
  List<ListElement>? get list;
  @override
  @JsonKey(ignore: true)
  _$$MineNobleConfigEntityImplCopyWith<_$MineNobleConfigEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ListElement _$ListElementFromJson(Map<String, dynamic> json) {
  return _ListElement.fromJson(json);
}

/// @nodoc
mixin _$ListElement {
  String? get first => throw _privateConstructorUsedError;
  String? get level => throw _privateConstructorUsedError;
  String? get renew => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_first')
  String? get isFirst => throw _privateConstructorUsedError;
  @JsonKey(name: 'first_refund_coins')
  String? get firstRefundCoin => throw _privateConstructorUsedError;
  @JsonKey(name: 'renew_refund_coins')
  String? get renewRefundCoin => throw _privateConstructorUsedError;
  @JsonKey(name: 'end_date')
  String? get endData => throw _privateConstructorUsedError;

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
      {String? first,
      String? level,
      String? renew,
      @JsonKey(name: 'is_first') String? isFirst,
      @JsonKey(name: 'first_refund_coins') String? firstRefundCoin,
      @JsonKey(name: 'renew_refund_coins') String? renewRefundCoin,
      @JsonKey(name: 'end_date') String? endData});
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
    Object? first = freezed,
    Object? level = freezed,
    Object? renew = freezed,
    Object? isFirst = freezed,
    Object? firstRefundCoin = freezed,
    Object? renewRefundCoin = freezed,
    Object? endData = freezed,
  }) {
    return _then(_value.copyWith(
      first: freezed == first
          ? _value.first
          : first // ignore: cast_nullable_to_non_nullable
              as String?,
      level: freezed == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as String?,
      renew: freezed == renew
          ? _value.renew
          : renew // ignore: cast_nullable_to_non_nullable
              as String?,
      isFirst: freezed == isFirst
          ? _value.isFirst
          : isFirst // ignore: cast_nullable_to_non_nullable
              as String?,
      firstRefundCoin: freezed == firstRefundCoin
          ? _value.firstRefundCoin
          : firstRefundCoin // ignore: cast_nullable_to_non_nullable
              as String?,
      renewRefundCoin: freezed == renewRefundCoin
          ? _value.renewRefundCoin
          : renewRefundCoin // ignore: cast_nullable_to_non_nullable
              as String?,
      endData: freezed == endData
          ? _value.endData
          : endData // ignore: cast_nullable_to_non_nullable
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
      {String? first,
      String? level,
      String? renew,
      @JsonKey(name: 'is_first') String? isFirst,
      @JsonKey(name: 'first_refund_coins') String? firstRefundCoin,
      @JsonKey(name: 'renew_refund_coins') String? renewRefundCoin,
      @JsonKey(name: 'end_date') String? endData});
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
    Object? first = freezed,
    Object? level = freezed,
    Object? renew = freezed,
    Object? isFirst = freezed,
    Object? firstRefundCoin = freezed,
    Object? renewRefundCoin = freezed,
    Object? endData = freezed,
  }) {
    return _then(_$ListElementImpl(
      first: freezed == first
          ? _value.first
          : first // ignore: cast_nullable_to_non_nullable
              as String?,
      level: freezed == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as String?,
      renew: freezed == renew
          ? _value.renew
          : renew // ignore: cast_nullable_to_non_nullable
              as String?,
      isFirst: freezed == isFirst
          ? _value.isFirst
          : isFirst // ignore: cast_nullable_to_non_nullable
              as String?,
      firstRefundCoin: freezed == firstRefundCoin
          ? _value.firstRefundCoin
          : firstRefundCoin // ignore: cast_nullable_to_non_nullable
              as String?,
      renewRefundCoin: freezed == renewRefundCoin
          ? _value.renewRefundCoin
          : renewRefundCoin // ignore: cast_nullable_to_non_nullable
              as String?,
      endData: freezed == endData
          ? _value.endData
          : endData // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListElementImpl implements _ListElement {
  const _$ListElementImpl(
      {this.first,
      this.level,
      this.renew,
      @JsonKey(name: 'is_first') this.isFirst,
      @JsonKey(name: 'first_refund_coins') this.firstRefundCoin,
      @JsonKey(name: 'renew_refund_coins') this.renewRefundCoin,
      @JsonKey(name: 'end_date') this.endData});

  factory _$ListElementImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListElementImplFromJson(json);

  @override
  final String? first;
  @override
  final String? level;
  @override
  final String? renew;
  @override
  @JsonKey(name: 'is_first')
  final String? isFirst;
  @override
  @JsonKey(name: 'first_refund_coins')
  final String? firstRefundCoin;
  @override
  @JsonKey(name: 'renew_refund_coins')
  final String? renewRefundCoin;
  @override
  @JsonKey(name: 'end_date')
  final String? endData;

  @override
  String toString() {
    return 'ListElement(first: $first, level: $level, renew: $renew, isFirst: $isFirst, firstRefundCoin: $firstRefundCoin, renewRefundCoin: $renewRefundCoin, endData: $endData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListElementImpl &&
            (identical(other.first, first) || other.first == first) &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.renew, renew) || other.renew == renew) &&
            (identical(other.isFirst, isFirst) || other.isFirst == isFirst) &&
            (identical(other.firstRefundCoin, firstRefundCoin) ||
                other.firstRefundCoin == firstRefundCoin) &&
            (identical(other.renewRefundCoin, renewRefundCoin) ||
                other.renewRefundCoin == renewRefundCoin) &&
            (identical(other.endData, endData) || other.endData == endData));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, first, level, renew, isFirst,
      firstRefundCoin, renewRefundCoin, endData);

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
      {final String? first,
      final String? level,
      final String? renew,
      @JsonKey(name: 'is_first') final String? isFirst,
      @JsonKey(name: 'first_refund_coins') final String? firstRefundCoin,
      @JsonKey(name: 'renew_refund_coins') final String? renewRefundCoin,
      @JsonKey(name: 'end_date') final String? endData}) = _$ListElementImpl;

  factory _ListElement.fromJson(Map<String, dynamic> json) =
      _$ListElementImpl.fromJson;

  @override
  String? get first;
  @override
  String? get level;
  @override
  String? get renew;
  @override
  @JsonKey(name: 'is_first')
  String? get isFirst;
  @override
  @JsonKey(name: 'first_refund_coins')
  String? get firstRefundCoin;
  @override
  @JsonKey(name: 'renew_refund_coins')
  String? get renewRefundCoin;
  @override
  @JsonKey(name: 'end_date')
  String? get endData;
  @override
  @JsonKey(ignore: true)
  _$$ListElementImplCopyWith<_$ListElementImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
