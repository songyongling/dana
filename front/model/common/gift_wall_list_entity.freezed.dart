// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gift_wall_list_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GiftWallListEntity _$GiftWallListEntityFromJson(Map<String, dynamic> json) {
  return _GiftWallListEntity.fromJson(json);
}

/// @nodoc
mixin _$GiftWallListEntity {
  @JsonKey(name: 'light_list')
  List<LightListElement>? get lightList => throw _privateConstructorUsedError;
  @JsonKey(name: 'not_illuminated_list')
  List<LightListElement>? get notIlluminatedList =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'light_list_count')
  String? get lightListCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'not_illuminated_list_count')
  String? get notLightListCount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GiftWallListEntityCopyWith<GiftWallListEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GiftWallListEntityCopyWith<$Res> {
  factory $GiftWallListEntityCopyWith(
          GiftWallListEntity value, $Res Function(GiftWallListEntity) then) =
      _$GiftWallListEntityCopyWithImpl<$Res, GiftWallListEntity>;
  @useResult
  $Res call(
      {@JsonKey(name: 'light_list') List<LightListElement>? lightList,
      @JsonKey(name: 'not_illuminated_list')
      List<LightListElement>? notIlluminatedList,
      @JsonKey(name: 'light_list_count') String? lightListCount,
      @JsonKey(name: 'not_illuminated_list_count') String? notLightListCount});
}

/// @nodoc
class _$GiftWallListEntityCopyWithImpl<$Res, $Val extends GiftWallListEntity>
    implements $GiftWallListEntityCopyWith<$Res> {
  _$GiftWallListEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lightList = freezed,
    Object? notIlluminatedList = freezed,
    Object? lightListCount = freezed,
    Object? notLightListCount = freezed,
  }) {
    return _then(_value.copyWith(
      lightList: freezed == lightList
          ? _value.lightList
          : lightList // ignore: cast_nullable_to_non_nullable
              as List<LightListElement>?,
      notIlluminatedList: freezed == notIlluminatedList
          ? _value.notIlluminatedList
          : notIlluminatedList // ignore: cast_nullable_to_non_nullable
              as List<LightListElement>?,
      lightListCount: freezed == lightListCount
          ? _value.lightListCount
          : lightListCount // ignore: cast_nullable_to_non_nullable
              as String?,
      notLightListCount: freezed == notLightListCount
          ? _value.notLightListCount
          : notLightListCount // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GiftWallListEntityImplCopyWith<$Res>
    implements $GiftWallListEntityCopyWith<$Res> {
  factory _$$GiftWallListEntityImplCopyWith(_$GiftWallListEntityImpl value,
          $Res Function(_$GiftWallListEntityImpl) then) =
      __$$GiftWallListEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'light_list') List<LightListElement>? lightList,
      @JsonKey(name: 'not_illuminated_list')
      List<LightListElement>? notIlluminatedList,
      @JsonKey(name: 'light_list_count') String? lightListCount,
      @JsonKey(name: 'not_illuminated_list_count') String? notLightListCount});
}

/// @nodoc
class __$$GiftWallListEntityImplCopyWithImpl<$Res>
    extends _$GiftWallListEntityCopyWithImpl<$Res, _$GiftWallListEntityImpl>
    implements _$$GiftWallListEntityImplCopyWith<$Res> {
  __$$GiftWallListEntityImplCopyWithImpl(_$GiftWallListEntityImpl _value,
      $Res Function(_$GiftWallListEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lightList = freezed,
    Object? notIlluminatedList = freezed,
    Object? lightListCount = freezed,
    Object? notLightListCount = freezed,
  }) {
    return _then(_$GiftWallListEntityImpl(
      lightList: freezed == lightList
          ? _value._lightList
          : lightList // ignore: cast_nullable_to_non_nullable
              as List<LightListElement>?,
      notIlluminatedList: freezed == notIlluminatedList
          ? _value._notIlluminatedList
          : notIlluminatedList // ignore: cast_nullable_to_non_nullable
              as List<LightListElement>?,
      lightListCount: freezed == lightListCount
          ? _value.lightListCount
          : lightListCount // ignore: cast_nullable_to_non_nullable
              as String?,
      notLightListCount: freezed == notLightListCount
          ? _value.notLightListCount
          : notLightListCount // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GiftWallListEntityImpl implements _GiftWallListEntity {
  const _$GiftWallListEntityImpl(
      {@JsonKey(name: 'light_list') final List<LightListElement>? lightList,
      @JsonKey(name: 'not_illuminated_list')
      final List<LightListElement>? notIlluminatedList,
      @JsonKey(name: 'light_list_count') this.lightListCount,
      @JsonKey(name: 'not_illuminated_list_count') this.notLightListCount})
      : _lightList = lightList,
        _notIlluminatedList = notIlluminatedList;

  factory _$GiftWallListEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$GiftWallListEntityImplFromJson(json);

  final List<LightListElement>? _lightList;
  @override
  @JsonKey(name: 'light_list')
  List<LightListElement>? get lightList {
    final value = _lightList;
    if (value == null) return null;
    if (_lightList is EqualUnmodifiableListView) return _lightList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<LightListElement>? _notIlluminatedList;
  @override
  @JsonKey(name: 'not_illuminated_list')
  List<LightListElement>? get notIlluminatedList {
    final value = _notIlluminatedList;
    if (value == null) return null;
    if (_notIlluminatedList is EqualUnmodifiableListView)
      return _notIlluminatedList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'light_list_count')
  final String? lightListCount;
  @override
  @JsonKey(name: 'not_illuminated_list_count')
  final String? notLightListCount;

  @override
  String toString() {
    return 'GiftWallListEntity(lightList: $lightList, notIlluminatedList: $notIlluminatedList, lightListCount: $lightListCount, notLightListCount: $notLightListCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GiftWallListEntityImpl &&
            const DeepCollectionEquality()
                .equals(other._lightList, _lightList) &&
            const DeepCollectionEquality()
                .equals(other._notIlluminatedList, _notIlluminatedList) &&
            (identical(other.lightListCount, lightListCount) ||
                other.lightListCount == lightListCount) &&
            (identical(other.notLightListCount, notLightListCount) ||
                other.notLightListCount == notLightListCount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_lightList),
      const DeepCollectionEquality().hash(_notIlluminatedList),
      lightListCount,
      notLightListCount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GiftWallListEntityImplCopyWith<_$GiftWallListEntityImpl> get copyWith =>
      __$$GiftWallListEntityImplCopyWithImpl<_$GiftWallListEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GiftWallListEntityImplToJson(
      this,
    );
  }
}

abstract class _GiftWallListEntity implements GiftWallListEntity {
  const factory _GiftWallListEntity(
      {@JsonKey(name: 'light_list') final List<LightListElement>? lightList,
      @JsonKey(name: 'not_illuminated_list')
      final List<LightListElement>? notIlluminatedList,
      @JsonKey(name: 'light_list_count') final String? lightListCount,
      @JsonKey(name: 'not_illuminated_list_count')
      final String? notLightListCount}) = _$GiftWallListEntityImpl;

  factory _GiftWallListEntity.fromJson(Map<String, dynamic> json) =
      _$GiftWallListEntityImpl.fromJson;

  @override
  @JsonKey(name: 'light_list')
  List<LightListElement>? get lightList;
  @override
  @JsonKey(name: 'not_illuminated_list')
  List<LightListElement>? get notIlluminatedList;
  @override
  @JsonKey(name: 'light_list_count')
  String? get lightListCount;
  @override
  @JsonKey(name: 'not_illuminated_list_count')
  String? get notLightListCount;
  @override
  @JsonKey(ignore: true)
  _$$GiftWallListEntityImplCopyWith<_$GiftWallListEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LightListElement _$LightListElementFromJson(Map<String, dynamic> json) {
  return _LightListElement.fromJson(json);
}

/// @nodoc
mixin _$LightListElement {
  @JsonKey(name: 'gift_id')
  String? get giftId => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  String? get price => throw _privateConstructorUsedError;
  String? get spic => throw _privateConstructorUsedError;
  String? get num => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LightListElementCopyWith<LightListElement> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LightListElementCopyWith<$Res> {
  factory $LightListElementCopyWith(
          LightListElement value, $Res Function(LightListElement) then) =
      _$LightListElementCopyWithImpl<$Res, LightListElement>;
  @useResult
  $Res call(
      {@JsonKey(name: 'gift_id') String? giftId,
      String? title,
      String? price,
      String? spic,
      String? num});
}

/// @nodoc
class _$LightListElementCopyWithImpl<$Res, $Val extends LightListElement>
    implements $LightListElementCopyWith<$Res> {
  _$LightListElementCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? giftId = freezed,
    Object? title = freezed,
    Object? price = freezed,
    Object? spic = freezed,
    Object? num = freezed,
  }) {
    return _then(_value.copyWith(
      giftId: freezed == giftId
          ? _value.giftId
          : giftId // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      spic: freezed == spic
          ? _value.spic
          : spic // ignore: cast_nullable_to_non_nullable
              as String?,
      num: freezed == num
          ? _value.num
          : num // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LightListElementImplCopyWith<$Res>
    implements $LightListElementCopyWith<$Res> {
  factory _$$LightListElementImplCopyWith(_$LightListElementImpl value,
          $Res Function(_$LightListElementImpl) then) =
      __$$LightListElementImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'gift_id') String? giftId,
      String? title,
      String? price,
      String? spic,
      String? num});
}

/// @nodoc
class __$$LightListElementImplCopyWithImpl<$Res>
    extends _$LightListElementCopyWithImpl<$Res, _$LightListElementImpl>
    implements _$$LightListElementImplCopyWith<$Res> {
  __$$LightListElementImplCopyWithImpl(_$LightListElementImpl _value,
      $Res Function(_$LightListElementImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? giftId = freezed,
    Object? title = freezed,
    Object? price = freezed,
    Object? spic = freezed,
    Object? num = freezed,
  }) {
    return _then(_$LightListElementImpl(
      giftId: freezed == giftId
          ? _value.giftId
          : giftId // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      spic: freezed == spic
          ? _value.spic
          : spic // ignore: cast_nullable_to_non_nullable
              as String?,
      num: freezed == num
          ? _value.num
          : num // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LightListElementImpl implements _LightListElement {
  const _$LightListElementImpl(
      {@JsonKey(name: 'gift_id') this.giftId,
      this.title,
      this.price,
      this.spic,
      this.num});

  factory _$LightListElementImpl.fromJson(Map<String, dynamic> json) =>
      _$$LightListElementImplFromJson(json);

  @override
  @JsonKey(name: 'gift_id')
  final String? giftId;
  @override
  final String? title;
  @override
  final String? price;
  @override
  final String? spic;
  @override
  final String? num;

  @override
  String toString() {
    return 'LightListElement(giftId: $giftId, title: $title, price: $price, spic: $spic, num: $num)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LightListElementImpl &&
            (identical(other.giftId, giftId) || other.giftId == giftId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.spic, spic) || other.spic == spic) &&
            (identical(other.num, num) || other.num == num));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, giftId, title, price, spic, num);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LightListElementImplCopyWith<_$LightListElementImpl> get copyWith =>
      __$$LightListElementImplCopyWithImpl<_$LightListElementImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LightListElementImplToJson(
      this,
    );
  }
}

abstract class _LightListElement implements LightListElement {
  const factory _LightListElement(
      {@JsonKey(name: 'gift_id') final String? giftId,
      final String? title,
      final String? price,
      final String? spic,
      final String? num}) = _$LightListElementImpl;

  factory _LightListElement.fromJson(Map<String, dynamic> json) =
      _$LightListElementImpl.fromJson;

  @override
  @JsonKey(name: 'gift_id')
  String? get giftId;
  @override
  String? get title;
  @override
  String? get price;
  @override
  String? get spic;
  @override
  String? get num;
  @override
  @JsonKey(ignore: true)
  _$$LightListElementImplCopyWith<_$LightListElementImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
