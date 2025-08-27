// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tab_room_banner_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TabRoomBannerEntity _$TabRoomBannerEntityFromJson(Map<String, dynamic> json) {
  return _TabRoomBannerEntity.fromJson(json);
}

/// @nodoc
mixin _$TabRoomBannerEntity {
  List<TabRoomBannerListEntity>? get list => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TabRoomBannerEntityCopyWith<TabRoomBannerEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TabRoomBannerEntityCopyWith<$Res> {
  factory $TabRoomBannerEntityCopyWith(
          TabRoomBannerEntity value, $Res Function(TabRoomBannerEntity) then) =
      _$TabRoomBannerEntityCopyWithImpl<$Res, TabRoomBannerEntity>;
  @useResult
  $Res call({List<TabRoomBannerListEntity>? list});
}

/// @nodoc
class _$TabRoomBannerEntityCopyWithImpl<$Res, $Val extends TabRoomBannerEntity>
    implements $TabRoomBannerEntityCopyWith<$Res> {
  _$TabRoomBannerEntityCopyWithImpl(this._value, this._then);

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
              as List<TabRoomBannerListEntity>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TabRoomBannerEntityImplCopyWith<$Res>
    implements $TabRoomBannerEntityCopyWith<$Res> {
  factory _$$TabRoomBannerEntityImplCopyWith(_$TabRoomBannerEntityImpl value,
          $Res Function(_$TabRoomBannerEntityImpl) then) =
      __$$TabRoomBannerEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<TabRoomBannerListEntity>? list});
}

/// @nodoc
class __$$TabRoomBannerEntityImplCopyWithImpl<$Res>
    extends _$TabRoomBannerEntityCopyWithImpl<$Res, _$TabRoomBannerEntityImpl>
    implements _$$TabRoomBannerEntityImplCopyWith<$Res> {
  __$$TabRoomBannerEntityImplCopyWithImpl(_$TabRoomBannerEntityImpl _value,
      $Res Function(_$TabRoomBannerEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_$TabRoomBannerEntityImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<TabRoomBannerListEntity>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TabRoomBannerEntityImpl implements _TabRoomBannerEntity {
  const _$TabRoomBannerEntityImpl({final List<TabRoomBannerListEntity>? list})
      : _list = list;

  factory _$TabRoomBannerEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$TabRoomBannerEntityImplFromJson(json);

  final List<TabRoomBannerListEntity>? _list;
  @override
  List<TabRoomBannerListEntity>? get list {
    final value = _list;
    if (value == null) return null;
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'TabRoomBannerEntity(list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TabRoomBannerEntityImpl &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TabRoomBannerEntityImplCopyWith<_$TabRoomBannerEntityImpl> get copyWith =>
      __$$TabRoomBannerEntityImplCopyWithImpl<_$TabRoomBannerEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TabRoomBannerEntityImplToJson(
      this,
    );
  }
}

abstract class _TabRoomBannerEntity implements TabRoomBannerEntity {
  const factory _TabRoomBannerEntity(
      {final List<TabRoomBannerListEntity>? list}) = _$TabRoomBannerEntityImpl;

  factory _TabRoomBannerEntity.fromJson(Map<String, dynamic> json) =
      _$TabRoomBannerEntityImpl.fromJson;

  @override
  List<TabRoomBannerListEntity>? get list;
  @override
  @JsonKey(ignore: true)
  _$$TabRoomBannerEntityImplCopyWith<_$TabRoomBannerEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TabRoomBannerListEntity _$TabRoomBannerListEntityFromJson(
    Map<String, dynamic> json) {
  return _TabRoomBannerListEntity.fromJson(json);
}

/// @nodoc
mixin _$TabRoomBannerListEntity {
  int? get id => throw _privateConstructorUsedError;
  int? get type => throw _privateConstructorUsedError;

  ///1顶部 2中部 3尾部
  int? get position => throw _privateConstructorUsedError;
  int? get startTm => throw _privateConstructorUsedError;
  int? get endTm => throw _privateConstructorUsedError;
  BodyEntity? get bodyMap => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TabRoomBannerListEntityCopyWith<TabRoomBannerListEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TabRoomBannerListEntityCopyWith<$Res> {
  factory $TabRoomBannerListEntityCopyWith(TabRoomBannerListEntity value,
          $Res Function(TabRoomBannerListEntity) then) =
      _$TabRoomBannerListEntityCopyWithImpl<$Res, TabRoomBannerListEntity>;
  @useResult
  $Res call(
      {int? id,
      int? type,
      int? position,
      int? startTm,
      int? endTm,
      BodyEntity? bodyMap});

  $BodyEntityCopyWith<$Res>? get bodyMap;
}

/// @nodoc
class _$TabRoomBannerListEntityCopyWithImpl<$Res,
        $Val extends TabRoomBannerListEntity>
    implements $TabRoomBannerListEntityCopyWith<$Res> {
  _$TabRoomBannerListEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? type = freezed,
    Object? position = freezed,
    Object? startTm = freezed,
    Object? endTm = freezed,
    Object? bodyMap = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int?,
      position: freezed == position
          ? _value.position
          : position // ignore: cast_nullable_to_non_nullable
              as int?,
      startTm: freezed == startTm
          ? _value.startTm
          : startTm // ignore: cast_nullable_to_non_nullable
              as int?,
      endTm: freezed == endTm
          ? _value.endTm
          : endTm // ignore: cast_nullable_to_non_nullable
              as int?,
      bodyMap: freezed == bodyMap
          ? _value.bodyMap
          : bodyMap // ignore: cast_nullable_to_non_nullable
              as BodyEntity?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $BodyEntityCopyWith<$Res>? get bodyMap {
    if (_value.bodyMap == null) {
      return null;
    }

    return $BodyEntityCopyWith<$Res>(_value.bodyMap!, (value) {
      return _then(_value.copyWith(bodyMap: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TabRoomBannerListEntityImplCopyWith<$Res>
    implements $TabRoomBannerListEntityCopyWith<$Res> {
  factory _$$TabRoomBannerListEntityImplCopyWith(
          _$TabRoomBannerListEntityImpl value,
          $Res Function(_$TabRoomBannerListEntityImpl) then) =
      __$$TabRoomBannerListEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? id,
      int? type,
      int? position,
      int? startTm,
      int? endTm,
      BodyEntity? bodyMap});

  @override
  $BodyEntityCopyWith<$Res>? get bodyMap;
}

/// @nodoc
class __$$TabRoomBannerListEntityImplCopyWithImpl<$Res>
    extends _$TabRoomBannerListEntityCopyWithImpl<$Res,
        _$TabRoomBannerListEntityImpl>
    implements _$$TabRoomBannerListEntityImplCopyWith<$Res> {
  __$$TabRoomBannerListEntityImplCopyWithImpl(
      _$TabRoomBannerListEntityImpl _value,
      $Res Function(_$TabRoomBannerListEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? type = freezed,
    Object? position = freezed,
    Object? startTm = freezed,
    Object? endTm = freezed,
    Object? bodyMap = freezed,
  }) {
    return _then(_$TabRoomBannerListEntityImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int?,
      position: freezed == position
          ? _value.position
          : position // ignore: cast_nullable_to_non_nullable
              as int?,
      startTm: freezed == startTm
          ? _value.startTm
          : startTm // ignore: cast_nullable_to_non_nullable
              as int?,
      endTm: freezed == endTm
          ? _value.endTm
          : endTm // ignore: cast_nullable_to_non_nullable
              as int?,
      bodyMap: freezed == bodyMap
          ? _value.bodyMap
          : bodyMap // ignore: cast_nullable_to_non_nullable
              as BodyEntity?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TabRoomBannerListEntityImpl implements _TabRoomBannerListEntity {
  const _$TabRoomBannerListEntityImpl(
      {this.id,
      this.type,
      this.position,
      this.startTm,
      this.endTm,
      this.bodyMap});

  factory _$TabRoomBannerListEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$TabRoomBannerListEntityImplFromJson(json);

  @override
  final int? id;
  @override
  final int? type;

  ///1顶部 2中部 3尾部
  @override
  final int? position;
  @override
  final int? startTm;
  @override
  final int? endTm;
  @override
  final BodyEntity? bodyMap;

  @override
  String toString() {
    return 'TabRoomBannerListEntity(id: $id, type: $type, position: $position, startTm: $startTm, endTm: $endTm, bodyMap: $bodyMap)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TabRoomBannerListEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.startTm, startTm) || other.startTm == startTm) &&
            (identical(other.endTm, endTm) || other.endTm == endTm) &&
            (identical(other.bodyMap, bodyMap) || other.bodyMap == bodyMap));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, type, position, startTm, endTm, bodyMap);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TabRoomBannerListEntityImplCopyWith<_$TabRoomBannerListEntityImpl>
      get copyWith => __$$TabRoomBannerListEntityImplCopyWithImpl<
          _$TabRoomBannerListEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TabRoomBannerListEntityImplToJson(
      this,
    );
  }
}

abstract class _TabRoomBannerListEntity implements TabRoomBannerListEntity {
  const factory _TabRoomBannerListEntity(
      {final int? id,
      final int? type,
      final int? position,
      final int? startTm,
      final int? endTm,
      final BodyEntity? bodyMap}) = _$TabRoomBannerListEntityImpl;

  factory _TabRoomBannerListEntity.fromJson(Map<String, dynamic> json) =
      _$TabRoomBannerListEntityImpl.fromJson;

  @override
  int? get id;
  @override
  int? get type;
  @override

  ///1顶部 2中部 3尾部
  int? get position;
  @override
  int? get startTm;
  @override
  int? get endTm;
  @override
  BodyEntity? get bodyMap;
  @override
  @JsonKey(ignore: true)
  _$$TabRoomBannerListEntityImplCopyWith<_$TabRoomBannerListEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

BodyEntity _$BodyEntityFromJson(Map<String, dynamic> json) {
  return _BodyEntity.fromJson(json);
}

/// @nodoc
mixin _$BodyEntity {
  String? get banner => throw _privateConstructorUsedError;
  String? get h5url => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  String? get skip_url => throw _privateConstructorUsedError;
  String? get skip_type => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BodyEntityCopyWith<BodyEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BodyEntityCopyWith<$Res> {
  factory $BodyEntityCopyWith(
          BodyEntity value, $Res Function(BodyEntity) then) =
      _$BodyEntityCopyWithImpl<$Res, BodyEntity>;
  @useResult
  $Res call(
      {String? banner,
      String? h5url,
      String? title,
      String? skip_url,
      String? skip_type});
}

/// @nodoc
class _$BodyEntityCopyWithImpl<$Res, $Val extends BodyEntity>
    implements $BodyEntityCopyWith<$Res> {
  _$BodyEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? banner = freezed,
    Object? h5url = freezed,
    Object? title = freezed,
    Object? skip_url = freezed,
    Object? skip_type = freezed,
  }) {
    return _then(_value.copyWith(
      banner: freezed == banner
          ? _value.banner
          : banner // ignore: cast_nullable_to_non_nullable
              as String?,
      h5url: freezed == h5url
          ? _value.h5url
          : h5url // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      skip_url: freezed == skip_url
          ? _value.skip_url
          : skip_url // ignore: cast_nullable_to_non_nullable
              as String?,
      skip_type: freezed == skip_type
          ? _value.skip_type
          : skip_type // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BodyEntityImplCopyWith<$Res>
    implements $BodyEntityCopyWith<$Res> {
  factory _$$BodyEntityImplCopyWith(
          _$BodyEntityImpl value, $Res Function(_$BodyEntityImpl) then) =
      __$$BodyEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? banner,
      String? h5url,
      String? title,
      String? skip_url,
      String? skip_type});
}

/// @nodoc
class __$$BodyEntityImplCopyWithImpl<$Res>
    extends _$BodyEntityCopyWithImpl<$Res, _$BodyEntityImpl>
    implements _$$BodyEntityImplCopyWith<$Res> {
  __$$BodyEntityImplCopyWithImpl(
      _$BodyEntityImpl _value, $Res Function(_$BodyEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? banner = freezed,
    Object? h5url = freezed,
    Object? title = freezed,
    Object? skip_url = freezed,
    Object? skip_type = freezed,
  }) {
    return _then(_$BodyEntityImpl(
      banner: freezed == banner
          ? _value.banner
          : banner // ignore: cast_nullable_to_non_nullable
              as String?,
      h5url: freezed == h5url
          ? _value.h5url
          : h5url // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      skip_url: freezed == skip_url
          ? _value.skip_url
          : skip_url // ignore: cast_nullable_to_non_nullable
              as String?,
      skip_type: freezed == skip_type
          ? _value.skip_type
          : skip_type // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BodyEntityImpl implements _BodyEntity {
  const _$BodyEntityImpl(
      {this.banner, this.h5url, this.title, this.skip_url, this.skip_type});

  factory _$BodyEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$BodyEntityImplFromJson(json);

  @override
  final String? banner;
  @override
  final String? h5url;
  @override
  final String? title;
  @override
  final String? skip_url;
  @override
  final String? skip_type;

  @override
  String toString() {
    return 'BodyEntity(banner: $banner, h5url: $h5url, title: $title, skip_url: $skip_url, skip_type: $skip_type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BodyEntityImpl &&
            (identical(other.banner, banner) || other.banner == banner) &&
            (identical(other.h5url, h5url) || other.h5url == h5url) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.skip_url, skip_url) ||
                other.skip_url == skip_url) &&
            (identical(other.skip_type, skip_type) ||
                other.skip_type == skip_type));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, banner, h5url, title, skip_url, skip_type);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BodyEntityImplCopyWith<_$BodyEntityImpl> get copyWith =>
      __$$BodyEntityImplCopyWithImpl<_$BodyEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BodyEntityImplToJson(
      this,
    );
  }
}

abstract class _BodyEntity implements BodyEntity {
  const factory _BodyEntity(
      {final String? banner,
      final String? h5url,
      final String? title,
      final String? skip_url,
      final String? skip_type}) = _$BodyEntityImpl;

  factory _BodyEntity.fromJson(Map<String, dynamic> json) =
      _$BodyEntityImpl.fromJson;

  @override
  String? get banner;
  @override
  String? get h5url;
  @override
  String? get title;
  @override
  String? get skip_url;
  @override
  String? get skip_type;
  @override
  @JsonKey(ignore: true)
  _$$BodyEntityImplCopyWith<_$BodyEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
