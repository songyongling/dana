// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dress_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DressEntity _$DressEntityFromJson(Map<String, dynamic> json) {
  return _DressEntity.fromJson(json);
}

/// @nodoc
mixin _$DressEntity {
  String? get ver => throw _privateConstructorUsedError;
  Dress? get dress => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DressEntityCopyWith<DressEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DressEntityCopyWith<$Res> {
  factory $DressEntityCopyWith(
          DressEntity value, $Res Function(DressEntity) then) =
      _$DressEntityCopyWithImpl<$Res, DressEntity>;
  @useResult
  $Res call({String? ver, Dress? dress});

  $DressCopyWith<$Res>? get dress;
}

/// @nodoc
class _$DressEntityCopyWithImpl<$Res, $Val extends DressEntity>
    implements $DressEntityCopyWith<$Res> {
  _$DressEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ver = freezed,
    Object? dress = freezed,
  }) {
    return _then(_value.copyWith(
      ver: freezed == ver
          ? _value.ver
          : ver // ignore: cast_nullable_to_non_nullable
              as String?,
      dress: freezed == dress
          ? _value.dress
          : dress // ignore: cast_nullable_to_non_nullable
              as Dress?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DressCopyWith<$Res>? get dress {
    if (_value.dress == null) {
      return null;
    }

    return $DressCopyWith<$Res>(_value.dress!, (value) {
      return _then(_value.copyWith(dress: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DressEntityImplCopyWith<$Res>
    implements $DressEntityCopyWith<$Res> {
  factory _$$DressEntityImplCopyWith(
          _$DressEntityImpl value, $Res Function(_$DressEntityImpl) then) =
      __$$DressEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? ver, Dress? dress});

  @override
  $DressCopyWith<$Res>? get dress;
}

/// @nodoc
class __$$DressEntityImplCopyWithImpl<$Res>
    extends _$DressEntityCopyWithImpl<$Res, _$DressEntityImpl>
    implements _$$DressEntityImplCopyWith<$Res> {
  __$$DressEntityImplCopyWithImpl(
      _$DressEntityImpl _value, $Res Function(_$DressEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ver = freezed,
    Object? dress = freezed,
  }) {
    return _then(_$DressEntityImpl(
      ver: freezed == ver
          ? _value.ver
          : ver // ignore: cast_nullable_to_non_nullable
              as String?,
      dress: freezed == dress
          ? _value.dress
          : dress // ignore: cast_nullable_to_non_nullable
              as Dress?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DressEntityImpl implements _DressEntity {
  const _$DressEntityImpl({this.ver, this.dress});

  factory _$DressEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$DressEntityImplFromJson(json);

  @override
  final String? ver;
  @override
  final Dress? dress;

  @override
  String toString() {
    return 'DressEntity(ver: $ver, dress: $dress)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DressEntityImpl &&
            (identical(other.ver, ver) || other.ver == ver) &&
            (identical(other.dress, dress) || other.dress == dress));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, ver, dress);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DressEntityImplCopyWith<_$DressEntityImpl> get copyWith =>
      __$$DressEntityImplCopyWithImpl<_$DressEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DressEntityImplToJson(
      this,
    );
  }
}

abstract class _DressEntity implements DressEntity {
  const factory _DressEntity({final String? ver, final Dress? dress}) =
      _$DressEntityImpl;

  factory _DressEntity.fromJson(Map<String, dynamic> json) =
      _$DressEntityImpl.fromJson;

  @override
  String? get ver;
  @override
  Dress? get dress;
  @override
  @JsonKey(ignore: true)
  _$$DressEntityImplCopyWith<_$DressEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Dress _$DressFromJson(Map<String, dynamic> json) {
  return _Dress.fromJson(json);
}

/// @nodoc
mixin _$Dress {
  @JsonKey(name: 'cars')
  List<DressType>? get dress1 => throw _privateConstructorUsedError;
  @JsonKey(name: 'avatars')
  List<DressType>? get dress2 => throw _privateConstructorUsedError;
  @JsonKey(name: 'chatBubbles')
  List<DressType>? get dress3 => throw _privateConstructorUsedError;
  @JsonKey(name: 'effects')
  List<DressType>? get dress4 => throw _privateConstructorUsedError;
  @JsonKey(name: 'waves')
  List<DressType>? get dress5 => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DressCopyWith<Dress> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DressCopyWith<$Res> {
  factory $DressCopyWith(Dress value, $Res Function(Dress) then) =
      _$DressCopyWithImpl<$Res, Dress>;
  @useResult
  $Res call(
      {@JsonKey(name: 'cars') List<DressType>? dress1,
      @JsonKey(name: 'avatars') List<DressType>? dress2,
      @JsonKey(name: 'chatBubbles') List<DressType>? dress3,
      @JsonKey(name: 'effects') List<DressType>? dress4,
      @JsonKey(name: 'waves') List<DressType>? dress5});
}

/// @nodoc
class _$DressCopyWithImpl<$Res, $Val extends Dress>
    implements $DressCopyWith<$Res> {
  _$DressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dress1 = freezed,
    Object? dress2 = freezed,
    Object? dress3 = freezed,
    Object? dress4 = freezed,
    Object? dress5 = freezed,
  }) {
    return _then(_value.copyWith(
      dress1: freezed == dress1
          ? _value.dress1
          : dress1 // ignore: cast_nullable_to_non_nullable
              as List<DressType>?,
      dress2: freezed == dress2
          ? _value.dress2
          : dress2 // ignore: cast_nullable_to_non_nullable
              as List<DressType>?,
      dress3: freezed == dress3
          ? _value.dress3
          : dress3 // ignore: cast_nullable_to_non_nullable
              as List<DressType>?,
      dress4: freezed == dress4
          ? _value.dress4
          : dress4 // ignore: cast_nullable_to_non_nullable
              as List<DressType>?,
      dress5: freezed == dress5
          ? _value.dress5
          : dress5 // ignore: cast_nullable_to_non_nullable
              as List<DressType>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DressImplCopyWith<$Res> implements $DressCopyWith<$Res> {
  factory _$$DressImplCopyWith(
          _$DressImpl value, $Res Function(_$DressImpl) then) =
      __$$DressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'cars') List<DressType>? dress1,
      @JsonKey(name: 'avatars') List<DressType>? dress2,
      @JsonKey(name: 'chatBubbles') List<DressType>? dress3,
      @JsonKey(name: 'effects') List<DressType>? dress4,
      @JsonKey(name: 'waves') List<DressType>? dress5});
}

/// @nodoc
class __$$DressImplCopyWithImpl<$Res>
    extends _$DressCopyWithImpl<$Res, _$DressImpl>
    implements _$$DressImplCopyWith<$Res> {
  __$$DressImplCopyWithImpl(
      _$DressImpl _value, $Res Function(_$DressImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dress1 = freezed,
    Object? dress2 = freezed,
    Object? dress3 = freezed,
    Object? dress4 = freezed,
    Object? dress5 = freezed,
  }) {
    return _then(_$DressImpl(
      dress1: freezed == dress1
          ? _value._dress1
          : dress1 // ignore: cast_nullable_to_non_nullable
              as List<DressType>?,
      dress2: freezed == dress2
          ? _value._dress2
          : dress2 // ignore: cast_nullable_to_non_nullable
              as List<DressType>?,
      dress3: freezed == dress3
          ? _value._dress3
          : dress3 // ignore: cast_nullable_to_non_nullable
              as List<DressType>?,
      dress4: freezed == dress4
          ? _value._dress4
          : dress4 // ignore: cast_nullable_to_non_nullable
              as List<DressType>?,
      dress5: freezed == dress5
          ? _value._dress5
          : dress5 // ignore: cast_nullable_to_non_nullable
              as List<DressType>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DressImpl implements _Dress {
  const _$DressImpl(
      {@JsonKey(name: 'cars') final List<DressType>? dress1,
      @JsonKey(name: 'avatars') final List<DressType>? dress2,
      @JsonKey(name: 'chatBubbles') final List<DressType>? dress3,
      @JsonKey(name: 'effects') final List<DressType>? dress4,
      @JsonKey(name: 'waves') final List<DressType>? dress5})
      : _dress1 = dress1,
        _dress2 = dress2,
        _dress3 = dress3,
        _dress4 = dress4,
        _dress5 = dress5;

  factory _$DressImpl.fromJson(Map<String, dynamic> json) =>
      _$$DressImplFromJson(json);

  final List<DressType>? _dress1;
  @override
  @JsonKey(name: 'cars')
  List<DressType>? get dress1 {
    final value = _dress1;
    if (value == null) return null;
    if (_dress1 is EqualUnmodifiableListView) return _dress1;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<DressType>? _dress2;
  @override
  @JsonKey(name: 'avatars')
  List<DressType>? get dress2 {
    final value = _dress2;
    if (value == null) return null;
    if (_dress2 is EqualUnmodifiableListView) return _dress2;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<DressType>? _dress3;
  @override
  @JsonKey(name: 'chatBubbles')
  List<DressType>? get dress3 {
    final value = _dress3;
    if (value == null) return null;
    if (_dress3 is EqualUnmodifiableListView) return _dress3;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<DressType>? _dress4;
  @override
  @JsonKey(name: 'effects')
  List<DressType>? get dress4 {
    final value = _dress4;
    if (value == null) return null;
    if (_dress4 is EqualUnmodifiableListView) return _dress4;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<DressType>? _dress5;
  @override
  @JsonKey(name: 'waves')
  List<DressType>? get dress5 {
    final value = _dress5;
    if (value == null) return null;
    if (_dress5 is EqualUnmodifiableListView) return _dress5;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Dress(dress1: $dress1, dress2: $dress2, dress3: $dress3, dress4: $dress4, dress5: $dress5)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DressImpl &&
            const DeepCollectionEquality().equals(other._dress1, _dress1) &&
            const DeepCollectionEquality().equals(other._dress2, _dress2) &&
            const DeepCollectionEquality().equals(other._dress3, _dress3) &&
            const DeepCollectionEquality().equals(other._dress4, _dress4) &&
            const DeepCollectionEquality().equals(other._dress5, _dress5));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_dress1),
      const DeepCollectionEquality().hash(_dress2),
      const DeepCollectionEquality().hash(_dress3),
      const DeepCollectionEquality().hash(_dress4),
      const DeepCollectionEquality().hash(_dress5));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DressImplCopyWith<_$DressImpl> get copyWith =>
      __$$DressImplCopyWithImpl<_$DressImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DressImplToJson(
      this,
    );
  }
}

abstract class _Dress implements Dress {
  const factory _Dress(
      {@JsonKey(name: 'cars') final List<DressType>? dress1,
      @JsonKey(name: 'avatars') final List<DressType>? dress2,
      @JsonKey(name: 'chatBubbles') final List<DressType>? dress3,
      @JsonKey(name: 'effects') final List<DressType>? dress4,
      @JsonKey(name: 'waves') final List<DressType>? dress5}) = _$DressImpl;

  factory _Dress.fromJson(Map<String, dynamic> json) = _$DressImpl.fromJson;

  @override
  @JsonKey(name: 'cars')
  List<DressType>? get dress1;
  @override
  @JsonKey(name: 'avatars')
  List<DressType>? get dress2;
  @override
  @JsonKey(name: 'chatBubbles')
  List<DressType>? get dress3;
  @override
  @JsonKey(name: 'effects')
  List<DressType>? get dress4;
  @override
  @JsonKey(name: 'waves')
  List<DressType>? get dress5;
  @override
  @JsonKey(ignore: true)
  _$$DressImplCopyWith<_$DressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DressType _$DressTypeFromJson(Map<String, dynamic> json) {
  return _DressType.fromJson(json);
}

/// @nodoc
mixin _$DressType {
  String? get id => throw _privateConstructorUsedError;
  String? get fusion => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  String? get mp4 => throw _privateConstructorUsedError;
  String? get pointNineUrl => throw _privateConstructorUsedError;
  String? get rtype => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DressTypeCopyWith<DressType> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DressTypeCopyWith<$Res> {
  factory $DressTypeCopyWith(DressType value, $Res Function(DressType) then) =
      _$DressTypeCopyWithImpl<$Res, DressType>;
  @useResult
  $Res call(
      {String? id,
      String? fusion,
      String? url,
      String? mp4,
      String? pointNineUrl,
      String? rtype});
}

/// @nodoc
class _$DressTypeCopyWithImpl<$Res, $Val extends DressType>
    implements $DressTypeCopyWith<$Res> {
  _$DressTypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? fusion = freezed,
    Object? url = freezed,
    Object? mp4 = freezed,
    Object? pointNineUrl = freezed,
    Object? rtype = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      fusion: freezed == fusion
          ? _value.fusion
          : fusion // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      mp4: freezed == mp4
          ? _value.mp4
          : mp4 // ignore: cast_nullable_to_non_nullable
              as String?,
      pointNineUrl: freezed == pointNineUrl
          ? _value.pointNineUrl
          : pointNineUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      rtype: freezed == rtype
          ? _value.rtype
          : rtype // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DressTypeImplCopyWith<$Res>
    implements $DressTypeCopyWith<$Res> {
  factory _$$DressTypeImplCopyWith(
          _$DressTypeImpl value, $Res Function(_$DressTypeImpl) then) =
      __$$DressTypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? fusion,
      String? url,
      String? mp4,
      String? pointNineUrl,
      String? rtype});
}

/// @nodoc
class __$$DressTypeImplCopyWithImpl<$Res>
    extends _$DressTypeCopyWithImpl<$Res, _$DressTypeImpl>
    implements _$$DressTypeImplCopyWith<$Res> {
  __$$DressTypeImplCopyWithImpl(
      _$DressTypeImpl _value, $Res Function(_$DressTypeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? fusion = freezed,
    Object? url = freezed,
    Object? mp4 = freezed,
    Object? pointNineUrl = freezed,
    Object? rtype = freezed,
  }) {
    return _then(_$DressTypeImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      fusion: freezed == fusion
          ? _value.fusion
          : fusion // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      mp4: freezed == mp4
          ? _value.mp4
          : mp4 // ignore: cast_nullable_to_non_nullable
              as String?,
      pointNineUrl: freezed == pointNineUrl
          ? _value.pointNineUrl
          : pointNineUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      rtype: freezed == rtype
          ? _value.rtype
          : rtype // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DressTypeImpl implements _DressType {
  const _$DressTypeImpl(
      {this.id,
      this.fusion,
      this.url,
      this.mp4,
      this.pointNineUrl,
      this.rtype});

  factory _$DressTypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$DressTypeImplFromJson(json);

  @override
  final String? id;
  @override
  final String? fusion;
  @override
  final String? url;
  @override
  final String? mp4;
  @override
  final String? pointNineUrl;
  @override
  final String? rtype;

  @override
  String toString() {
    return 'DressType(id: $id, fusion: $fusion, url: $url, mp4: $mp4, pointNineUrl: $pointNineUrl, rtype: $rtype)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DressTypeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fusion, fusion) || other.fusion == fusion) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.mp4, mp4) || other.mp4 == mp4) &&
            (identical(other.pointNineUrl, pointNineUrl) ||
                other.pointNineUrl == pointNineUrl) &&
            (identical(other.rtype, rtype) || other.rtype == rtype));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, fusion, url, mp4, pointNineUrl, rtype);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DressTypeImplCopyWith<_$DressTypeImpl> get copyWith =>
      __$$DressTypeImplCopyWithImpl<_$DressTypeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DressTypeImplToJson(
      this,
    );
  }
}

abstract class _DressType implements DressType {
  const factory _DressType(
      {final String? id,
      final String? fusion,
      final String? url,
      final String? mp4,
      final String? pointNineUrl,
      final String? rtype}) = _$DressTypeImpl;

  factory _DressType.fromJson(Map<String, dynamic> json) =
      _$DressTypeImpl.fromJson;

  @override
  String? get id;
  @override
  String? get fusion;
  @override
  String? get url;
  @override
  String? get mp4;
  @override
  String? get pointNineUrl;
  @override
  String? get rtype;
  @override
  @JsonKey(ignore: true)
  _$$DressTypeImplCopyWith<_$DressTypeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
