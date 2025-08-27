// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'homepage_popup_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HomepagePopupEntity _$HomepagePopupEntityFromJson(Map<String, dynamic> json) {
  return _HomepagePopupEntity.fromJson(json);
}

/// @nodoc
mixin _$HomepagePopupEntity {
  String? get id => throw _privateConstructorUsedError;
  String? get type => throw _privateConstructorUsedError;
  String? get showCount => throw _privateConstructorUsedError;
  String? get banner => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HomepagePopupEntityCopyWith<HomepagePopupEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomepagePopupEntityCopyWith<$Res> {
  factory $HomepagePopupEntityCopyWith(
          HomepagePopupEntity value, $Res Function(HomepagePopupEntity) then) =
      _$HomepagePopupEntityCopyWithImpl<$Res, HomepagePopupEntity>;
  @useResult
  $Res call(
      {String? id,
      String? type,
      String? showCount,
      String? banner,
      String? url});
}

/// @nodoc
class _$HomepagePopupEntityCopyWithImpl<$Res, $Val extends HomepagePopupEntity>
    implements $HomepagePopupEntityCopyWith<$Res> {
  _$HomepagePopupEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? type = freezed,
    Object? showCount = freezed,
    Object? banner = freezed,
    Object? url = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      showCount: freezed == showCount
          ? _value.showCount
          : showCount // ignore: cast_nullable_to_non_nullable
              as String?,
      banner: freezed == banner
          ? _value.banner
          : banner // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HomepagePopupEntityImplCopyWith<$Res>
    implements $HomepagePopupEntityCopyWith<$Res> {
  factory _$$HomepagePopupEntityImplCopyWith(_$HomepagePopupEntityImpl value,
          $Res Function(_$HomepagePopupEntityImpl) then) =
      __$$HomepagePopupEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? type,
      String? showCount,
      String? banner,
      String? url});
}

/// @nodoc
class __$$HomepagePopupEntityImplCopyWithImpl<$Res>
    extends _$HomepagePopupEntityCopyWithImpl<$Res, _$HomepagePopupEntityImpl>
    implements _$$HomepagePopupEntityImplCopyWith<$Res> {
  __$$HomepagePopupEntityImplCopyWithImpl(_$HomepagePopupEntityImpl _value,
      $Res Function(_$HomepagePopupEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? type = freezed,
    Object? showCount = freezed,
    Object? banner = freezed,
    Object? url = freezed,
  }) {
    return _then(_$HomepagePopupEntityImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      showCount: freezed == showCount
          ? _value.showCount
          : showCount // ignore: cast_nullable_to_non_nullable
              as String?,
      banner: freezed == banner
          ? _value.banner
          : banner // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HomepagePopupEntityImpl implements _HomepagePopupEntity {
  const _$HomepagePopupEntityImpl(
      {this.id, this.type, this.showCount, this.banner, this.url});

  factory _$HomepagePopupEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$HomepagePopupEntityImplFromJson(json);

  @override
  final String? id;
  @override
  final String? type;
  @override
  final String? showCount;
  @override
  final String? banner;
  @override
  final String? url;

  @override
  String toString() {
    return 'HomepagePopupEntity(id: $id, type: $type, showCount: $showCount, banner: $banner, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomepagePopupEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.showCount, showCount) ||
                other.showCount == showCount) &&
            (identical(other.banner, banner) || other.banner == banner) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, type, showCount, banner, url);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HomepagePopupEntityImplCopyWith<_$HomepagePopupEntityImpl> get copyWith =>
      __$$HomepagePopupEntityImplCopyWithImpl<_$HomepagePopupEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HomepagePopupEntityImplToJson(
      this,
    );
  }
}

abstract class _HomepagePopupEntity implements HomepagePopupEntity {
  const factory _HomepagePopupEntity(
      {final String? id,
      final String? type,
      final String? showCount,
      final String? banner,
      final String? url}) = _$HomepagePopupEntityImpl;

  factory _HomepagePopupEntity.fromJson(Map<String, dynamic> json) =
      _$HomepagePopupEntityImpl.fromJson;

  @override
  String? get id;
  @override
  String? get type;
  @override
  String? get showCount;
  @override
  String? get banner;
  @override
  String? get url;
  @override
  @JsonKey(ignore: true)
  _$$HomepagePopupEntityImplCopyWith<_$HomepagePopupEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
