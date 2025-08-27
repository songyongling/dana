// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room_red_packet_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoomRedPacketEntity _$RoomRedPacketEntityFromJson(Map<String, dynamic> json) {
  return _RoomRedPacketEntity.fromJson(json);
}

/// @nodoc
mixin _$RoomRedPacketEntity {
  String? get serviceTime => throw _privateConstructorUsedError;
  List<RoomRedPacketListElement>? get list =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomRedPacketEntityCopyWith<RoomRedPacketEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomRedPacketEntityCopyWith<$Res> {
  factory $RoomRedPacketEntityCopyWith(
          RoomRedPacketEntity value, $Res Function(RoomRedPacketEntity) then) =
      _$RoomRedPacketEntityCopyWithImpl<$Res, RoomRedPacketEntity>;
  @useResult
  $Res call({String? serviceTime, List<RoomRedPacketListElement>? list});
}

/// @nodoc
class _$RoomRedPacketEntityCopyWithImpl<$Res, $Val extends RoomRedPacketEntity>
    implements $RoomRedPacketEntityCopyWith<$Res> {
  _$RoomRedPacketEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serviceTime = freezed,
    Object? list = freezed,
  }) {
    return _then(_value.copyWith(
      serviceTime: freezed == serviceTime
          ? _value.serviceTime
          : serviceTime // ignore: cast_nullable_to_non_nullable
              as String?,
      list: freezed == list
          ? _value.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<RoomRedPacketListElement>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoomRedPacketEntityImplCopyWith<$Res>
    implements $RoomRedPacketEntityCopyWith<$Res> {
  factory _$$RoomRedPacketEntityImplCopyWith(_$RoomRedPacketEntityImpl value,
          $Res Function(_$RoomRedPacketEntityImpl) then) =
      __$$RoomRedPacketEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? serviceTime, List<RoomRedPacketListElement>? list});
}

/// @nodoc
class __$$RoomRedPacketEntityImplCopyWithImpl<$Res>
    extends _$RoomRedPacketEntityCopyWithImpl<$Res, _$RoomRedPacketEntityImpl>
    implements _$$RoomRedPacketEntityImplCopyWith<$Res> {
  __$$RoomRedPacketEntityImplCopyWithImpl(_$RoomRedPacketEntityImpl _value,
      $Res Function(_$RoomRedPacketEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serviceTime = freezed,
    Object? list = freezed,
  }) {
    return _then(_$RoomRedPacketEntityImpl(
      serviceTime: freezed == serviceTime
          ? _value.serviceTime
          : serviceTime // ignore: cast_nullable_to_non_nullable
              as String?,
      list: freezed == list
          ? _value.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<RoomRedPacketListElement>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomRedPacketEntityImpl implements _RoomRedPacketEntity {
  const _$RoomRedPacketEntityImpl({this.serviceTime, this.list});

  factory _$RoomRedPacketEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomRedPacketEntityImplFromJson(json);

  @override
  final String? serviceTime;
  @override
  final List<RoomRedPacketListElement>? list;

  @override
  String toString() {
    return 'RoomRedPacketEntity(serviceTime: $serviceTime, list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomRedPacketEntityImpl &&
            (identical(other.serviceTime, serviceTime) ||
                other.serviceTime == serviceTime) &&
            const DeepCollectionEquality().equals(other.list, list));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, serviceTime, const DeepCollectionEquality().hash(list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomRedPacketEntityImplCopyWith<_$RoomRedPacketEntityImpl> get copyWith =>
      __$$RoomRedPacketEntityImplCopyWithImpl<_$RoomRedPacketEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomRedPacketEntityImplToJson(
      this,
    );
  }
}

abstract class _RoomRedPacketEntity implements RoomRedPacketEntity {
  const factory _RoomRedPacketEntity(
      {final String? serviceTime,
      final List<RoomRedPacketListElement>? list}) = _$RoomRedPacketEntityImpl;

  factory _RoomRedPacketEntity.fromJson(Map<String, dynamic> json) =
      _$RoomRedPacketEntityImpl.fromJson;

  @override
  String? get serviceTime;
  @override
  List<RoomRedPacketListElement>? get list;
  @override
  @JsonKey(ignore: true)
  _$$RoomRedPacketEntityImplCopyWith<_$RoomRedPacketEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RoomRedPacketListElement _$RoomRedPacketListElementFromJson(
    Map<String, dynamic> json) {
  return _RoomRedPacketListElement.fromJson(json);
}

/// @nodoc
mixin _$RoomRedPacketListElement {
  String? get id => throw _privateConstructorUsedError;
  String? get rid => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;
  String? get num => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  @JsonKey(name: 'head_img')
  String? get headImg => throw _privateConstructorUsedError;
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
  $RoomRedPacketListElementCopyWith<RoomRedPacketListElement> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomRedPacketListElementCopyWith<$Res> {
  factory $RoomRedPacketListElementCopyWith(RoomRedPacketListElement value,
          $Res Function(RoomRedPacketListElement) then) =
      _$RoomRedPacketListElementCopyWithImpl<$Res, RoomRedPacketListElement>;
  @useResult
  $Res call(
      {String? id,
      String? rid,
      String? uid,
      String? num,
      String? nickname,
      @JsonKey(name: 'head_img') String? headImg,
      @JsonKey(name: 'money_coin') String? moneyCoin,
      @JsonKey(name: 'receive_at') String? receiveAt,
      @JsonKey(name: 'expire_at') String? expireAt,
      @JsonKey(name: 'created_at') String? createdAt,
      String? status});
}

/// @nodoc
class _$RoomRedPacketListElementCopyWithImpl<$Res,
        $Val extends RoomRedPacketListElement>
    implements $RoomRedPacketListElementCopyWith<$Res> {
  _$RoomRedPacketListElementCopyWithImpl(this._value, this._then);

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
    Object? nickname = freezed,
    Object? headImg = freezed,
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
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      headImg: freezed == headImg
          ? _value.headImg
          : headImg // ignore: cast_nullable_to_non_nullable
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
abstract class _$$RoomRedPacketListElementImplCopyWith<$Res>
    implements $RoomRedPacketListElementCopyWith<$Res> {
  factory _$$RoomRedPacketListElementImplCopyWith(
          _$RoomRedPacketListElementImpl value,
          $Res Function(_$RoomRedPacketListElementImpl) then) =
      __$$RoomRedPacketListElementImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? rid,
      String? uid,
      String? num,
      String? nickname,
      @JsonKey(name: 'head_img') String? headImg,
      @JsonKey(name: 'money_coin') String? moneyCoin,
      @JsonKey(name: 'receive_at') String? receiveAt,
      @JsonKey(name: 'expire_at') String? expireAt,
      @JsonKey(name: 'created_at') String? createdAt,
      String? status});
}

/// @nodoc
class __$$RoomRedPacketListElementImplCopyWithImpl<$Res>
    extends _$RoomRedPacketListElementCopyWithImpl<$Res,
        _$RoomRedPacketListElementImpl>
    implements _$$RoomRedPacketListElementImplCopyWith<$Res> {
  __$$RoomRedPacketListElementImplCopyWithImpl(
      _$RoomRedPacketListElementImpl _value,
      $Res Function(_$RoomRedPacketListElementImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? rid = freezed,
    Object? uid = freezed,
    Object? num = freezed,
    Object? nickname = freezed,
    Object? headImg = freezed,
    Object? moneyCoin = freezed,
    Object? receiveAt = freezed,
    Object? expireAt = freezed,
    Object? createdAt = freezed,
    Object? status = freezed,
  }) {
    return _then(_$RoomRedPacketListElementImpl(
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
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      headImg: freezed == headImg
          ? _value.headImg
          : headImg // ignore: cast_nullable_to_non_nullable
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
class _$RoomRedPacketListElementImpl implements _RoomRedPacketListElement {
  const _$RoomRedPacketListElementImpl(
      {this.id,
      this.rid,
      this.uid,
      this.num,
      this.nickname,
      @JsonKey(name: 'head_img') this.headImg,
      @JsonKey(name: 'money_coin') this.moneyCoin,
      @JsonKey(name: 'receive_at') this.receiveAt,
      @JsonKey(name: 'expire_at') this.expireAt,
      @JsonKey(name: 'created_at') this.createdAt,
      this.status});

  factory _$RoomRedPacketListElementImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomRedPacketListElementImplFromJson(json);

  @override
  final String? id;
  @override
  final String? rid;
  @override
  final String? uid;
  @override
  final String? num;
  @override
  final String? nickname;
  @override
  @JsonKey(name: 'head_img')
  final String? headImg;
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
    return 'RoomRedPacketListElement(id: $id, rid: $rid, uid: $uid, num: $num, nickname: $nickname, headImg: $headImg, moneyCoin: $moneyCoin, receiveAt: $receiveAt, expireAt: $expireAt, createdAt: $createdAt, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomRedPacketListElementImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.rid, rid) || other.rid == rid) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.num, num) || other.num == num) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.headImg, headImg) || other.headImg == headImg) &&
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
  int get hashCode => Object.hash(runtimeType, id, rid, uid, num, nickname,
      headImg, moneyCoin, receiveAt, expireAt, createdAt, status);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomRedPacketListElementImplCopyWith<_$RoomRedPacketListElementImpl>
      get copyWith => __$$RoomRedPacketListElementImplCopyWithImpl<
          _$RoomRedPacketListElementImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomRedPacketListElementImplToJson(
      this,
    );
  }
}

abstract class _RoomRedPacketListElement implements RoomRedPacketListElement {
  const factory _RoomRedPacketListElement(
      {final String? id,
      final String? rid,
      final String? uid,
      final String? num,
      final String? nickname,
      @JsonKey(name: 'head_img') final String? headImg,
      @JsonKey(name: 'money_coin') final String? moneyCoin,
      @JsonKey(name: 'receive_at') final String? receiveAt,
      @JsonKey(name: 'expire_at') final String? expireAt,
      @JsonKey(name: 'created_at') final String? createdAt,
      final String? status}) = _$RoomRedPacketListElementImpl;

  factory _RoomRedPacketListElement.fromJson(Map<String, dynamic> json) =
      _$RoomRedPacketListElementImpl.fromJson;

  @override
  String? get id;
  @override
  String? get rid;
  @override
  String? get uid;
  @override
  String? get num;
  @override
  String? get nickname;
  @override
  @JsonKey(name: 'head_img')
  String? get headImg;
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
  _$$RoomRedPacketListElementImplCopyWith<_$RoomRedPacketListElementImpl>
      get copyWith => throw _privateConstructorUsedError;
}
