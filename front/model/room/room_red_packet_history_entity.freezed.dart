// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room_red_packet_history_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoomRedPacketHistoryEntity _$RoomRedPacketHistoryEntityFromJson(
    Map<String, dynamic> json) {
  return _RoomRedPacketHistoryEntity.fromJson(json);
}

/// @nodoc
mixin _$RoomRedPacketHistoryEntity {
  String? get count => throw _privateConstructorUsedError;
  List<ListElement>? get list => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomRedPacketHistoryEntityCopyWith<RoomRedPacketHistoryEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomRedPacketHistoryEntityCopyWith<$Res> {
  factory $RoomRedPacketHistoryEntityCopyWith(RoomRedPacketHistoryEntity value,
          $Res Function(RoomRedPacketHistoryEntity) then) =
      _$RoomRedPacketHistoryEntityCopyWithImpl<$Res,
          RoomRedPacketHistoryEntity>;
  @useResult
  $Res call({String? count, List<ListElement>? list});
}

/// @nodoc
class _$RoomRedPacketHistoryEntityCopyWithImpl<$Res,
        $Val extends RoomRedPacketHistoryEntity>
    implements $RoomRedPacketHistoryEntityCopyWith<$Res> {
  _$RoomRedPacketHistoryEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = freezed,
    Object? list = freezed,
  }) {
    return _then(_value.copyWith(
      count: freezed == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as String?,
      list: freezed == list
          ? _value.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ListElement>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoomRedPacketHistoryEntityImplCopyWith<$Res>
    implements $RoomRedPacketHistoryEntityCopyWith<$Res> {
  factory _$$RoomRedPacketHistoryEntityImplCopyWith(
          _$RoomRedPacketHistoryEntityImpl value,
          $Res Function(_$RoomRedPacketHistoryEntityImpl) then) =
      __$$RoomRedPacketHistoryEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? count, List<ListElement>? list});
}

/// @nodoc
class __$$RoomRedPacketHistoryEntityImplCopyWithImpl<$Res>
    extends _$RoomRedPacketHistoryEntityCopyWithImpl<$Res,
        _$RoomRedPacketHistoryEntityImpl>
    implements _$$RoomRedPacketHistoryEntityImplCopyWith<$Res> {
  __$$RoomRedPacketHistoryEntityImplCopyWithImpl(
      _$RoomRedPacketHistoryEntityImpl _value,
      $Res Function(_$RoomRedPacketHistoryEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = freezed,
    Object? list = freezed,
  }) {
    return _then(_$RoomRedPacketHistoryEntityImpl(
      count: freezed == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as String?,
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ListElement>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomRedPacketHistoryEntityImpl implements _RoomRedPacketHistoryEntity {
  const _$RoomRedPacketHistoryEntityImpl(
      {this.count, final List<ListElement>? list})
      : _list = list;

  factory _$RoomRedPacketHistoryEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$RoomRedPacketHistoryEntityImplFromJson(json);

  @override
  final String? count;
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
    return 'RoomRedPacketHistoryEntity(count: $count, list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomRedPacketHistoryEntityImpl &&
            (identical(other.count, count) || other.count == count) &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, count, const DeepCollectionEquality().hash(_list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomRedPacketHistoryEntityImplCopyWith<_$RoomRedPacketHistoryEntityImpl>
      get copyWith => __$$RoomRedPacketHistoryEntityImplCopyWithImpl<
          _$RoomRedPacketHistoryEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomRedPacketHistoryEntityImplToJson(
      this,
    );
  }
}

abstract class _RoomRedPacketHistoryEntity
    implements RoomRedPacketHistoryEntity {
  const factory _RoomRedPacketHistoryEntity(
      {final String? count,
      final List<ListElement>? list}) = _$RoomRedPacketHistoryEntityImpl;

  factory _RoomRedPacketHistoryEntity.fromJson(Map<String, dynamic> json) =
      _$RoomRedPacketHistoryEntityImpl.fromJson;

  @override
  String? get count;
  @override
  List<ListElement>? get list;
  @override
  @JsonKey(ignore: true)
  _$$RoomRedPacketHistoryEntityImplCopyWith<_$RoomRedPacketHistoryEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ListElement _$ListElementFromJson(Map<String, dynamic> json) {
  return _ListElement.fromJson(json);
}

/// @nodoc
mixin _$ListElement {
  String? get id => throw _privateConstructorUsedError;
  String? get rid => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;
  String? get num => throw _privateConstructorUsedError;
  @JsonKey(name: 'money_coin')
  String? get moneyCoin => throw _privateConstructorUsedError;
  @JsonKey(name: 'receive_at')
  String? get receiveAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'expire_at')
  String? get expireAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;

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
      {String? id,
      String? rid,
      String? uid,
      String? num,
      @JsonKey(name: 'money_coin') String? moneyCoin,
      @JsonKey(name: 'receive_at') String? receiveAt,
      @JsonKey(name: 'expire_at') String? expireAt,
      @JsonKey(name: 'created_at') String? createdAt,
      String? status});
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
    Object? id = freezed,
    Object? rid = freezed,
    Object? uid = freezed,
    Object? num = freezed,
    Object? moneyCoin = freezed,
    Object? receiveAt = freezed,
    Object? expireAt = freezed,
    Object? createdAt = freezed,
    Object? status = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      num: freezed == num
          ? _value.num
          : num // ignore: cast_nullable_to_non_nullable
              as String?,
      moneyCoin: freezed == moneyCoin
          ? _value.moneyCoin
          : moneyCoin // ignore: cast_nullable_to_non_nullable
              as String?,
      receiveAt: freezed == receiveAt
          ? _value.receiveAt
          : receiveAt // ignore: cast_nullable_to_non_nullable
              as String?,
      expireAt: freezed == expireAt
          ? _value.expireAt
          : expireAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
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
      {String? id,
      String? rid,
      String? uid,
      String? num,
      @JsonKey(name: 'money_coin') String? moneyCoin,
      @JsonKey(name: 'receive_at') String? receiveAt,
      @JsonKey(name: 'expire_at') String? expireAt,
      @JsonKey(name: 'created_at') String? createdAt,
      String? status});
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
    Object? id = freezed,
    Object? rid = freezed,
    Object? uid = freezed,
    Object? num = freezed,
    Object? moneyCoin = freezed,
    Object? receiveAt = freezed,
    Object? expireAt = freezed,
    Object? createdAt = freezed,
    Object? status = freezed,
  }) {
    return _then(_$ListElementImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      num: freezed == num
          ? _value.num
          : num // ignore: cast_nullable_to_non_nullable
              as String?,
      moneyCoin: freezed == moneyCoin
          ? _value.moneyCoin
          : moneyCoin // ignore: cast_nullable_to_non_nullable
              as String?,
      receiveAt: freezed == receiveAt
          ? _value.receiveAt
          : receiveAt // ignore: cast_nullable_to_non_nullable
              as String?,
      expireAt: freezed == expireAt
          ? _value.expireAt
          : expireAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListElementImpl implements _ListElement {
  const _$ListElementImpl(
      {this.id,
      this.rid,
      this.uid,
      this.num,
      @JsonKey(name: 'money_coin') this.moneyCoin,
      @JsonKey(name: 'receive_at') this.receiveAt,
      @JsonKey(name: 'expire_at') this.expireAt,
      @JsonKey(name: 'created_at') this.createdAt,
      this.status});

  factory _$ListElementImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListElementImplFromJson(json);

  @override
  final String? id;
  @override
  final String? rid;
  @override
  final String? uid;
  @override
  final String? num;
  @override
  @JsonKey(name: 'money_coin')
  final String? moneyCoin;
  @override
  @JsonKey(name: 'receive_at')
  final String? receiveAt;
  @override
  @JsonKey(name: 'expire_at')
  final String? expireAt;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  final String? status;

  @override
  String toString() {
    return 'ListElement(id: $id, rid: $rid, uid: $uid, num: $num, moneyCoin: $moneyCoin, receiveAt: $receiveAt, expireAt: $expireAt, createdAt: $createdAt, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListElementImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.rid, rid) || other.rid == rid) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.num, num) || other.num == num) &&
            (identical(other.moneyCoin, moneyCoin) ||
                other.moneyCoin == moneyCoin) &&
            (identical(other.receiveAt, receiveAt) ||
                other.receiveAt == receiveAt) &&
            (identical(other.expireAt, expireAt) ||
                other.expireAt == expireAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, rid, uid, num, moneyCoin,
      receiveAt, expireAt, createdAt, status);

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
      {final String? id,
      final String? rid,
      final String? uid,
      final String? num,
      @JsonKey(name: 'money_coin') final String? moneyCoin,
      @JsonKey(name: 'receive_at') final String? receiveAt,
      @JsonKey(name: 'expire_at') final String? expireAt,
      @JsonKey(name: 'created_at') final String? createdAt,
      final String? status}) = _$ListElementImpl;

  factory _ListElement.fromJson(Map<String, dynamic> json) =
      _$ListElementImpl.fromJson;

  @override
  String? get id;
  @override
  String? get rid;
  @override
  String? get uid;
  @override
  String? get num;
  @override
  @JsonKey(name: 'money_coin')
  String? get moneyCoin;
  @override
  @JsonKey(name: 'receive_at')
  String? get receiveAt;
  @override
  @JsonKey(name: 'expire_at')
  String? get expireAt;
  @override
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  String? get status;
  @override
  @JsonKey(ignore: true)
  _$$ListElementImplCopyWith<_$ListElementImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
