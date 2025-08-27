// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'system_message_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SystemMessageEntity _$SystemMessageEntityFromJson(Map<String, dynamic> json) {
  return _SystemMessageEntity.fromJson(json);
}

/// @nodoc
mixin _$SystemMessageEntity {
  String? get cover => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  String? get desc => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SystemMessageEntityCopyWith<SystemMessageEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SystemMessageEntityCopyWith<$Res> {
  factory $SystemMessageEntityCopyWith(
          SystemMessageEntity value, $Res Function(SystemMessageEntity) then) =
      _$SystemMessageEntityCopyWithImpl<$Res, SystemMessageEntity>;
  @useResult
  $Res call({String? cover, String? title, String? desc, String? url});
}

/// @nodoc
class _$SystemMessageEntityCopyWithImpl<$Res, $Val extends SystemMessageEntity>
    implements $SystemMessageEntityCopyWith<$Res> {
  _$SystemMessageEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cover = freezed,
    Object? title = freezed,
    Object? desc = freezed,
    Object? url = freezed,
  }) {
    return _then(_value.copyWith(
      cover: freezed == cover
          ? _value.cover
          : cover // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SystemMessageEntityImplCopyWith<$Res>
    implements $SystemMessageEntityCopyWith<$Res> {
  factory _$$SystemMessageEntityImplCopyWith(_$SystemMessageEntityImpl value,
          $Res Function(_$SystemMessageEntityImpl) then) =
      __$$SystemMessageEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? cover, String? title, String? desc, String? url});
}

/// @nodoc
class __$$SystemMessageEntityImplCopyWithImpl<$Res>
    extends _$SystemMessageEntityCopyWithImpl<$Res, _$SystemMessageEntityImpl>
    implements _$$SystemMessageEntityImplCopyWith<$Res> {
  __$$SystemMessageEntityImplCopyWithImpl(_$SystemMessageEntityImpl _value,
      $Res Function(_$SystemMessageEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cover = freezed,
    Object? title = freezed,
    Object? desc = freezed,
    Object? url = freezed,
  }) {
    return _then(_$SystemMessageEntityImpl(
      cover: freezed == cover
          ? _value.cover
          : cover // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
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
class _$SystemMessageEntityImpl implements _SystemMessageEntity {
  const _$SystemMessageEntityImpl(
      {this.cover, this.title, this.desc, this.url});

  factory _$SystemMessageEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$SystemMessageEntityImplFromJson(json);

  @override
  final String? cover;
  @override
  final String? title;
  @override
  final String? desc;
  @override
  final String? url;

  @override
  String toString() {
    return 'SystemMessageEntity(cover: $cover, title: $title, desc: $desc, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SystemMessageEntityImpl &&
            (identical(other.cover, cover) || other.cover == cover) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.desc, desc) || other.desc == desc) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, cover, title, desc, url);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SystemMessageEntityImplCopyWith<_$SystemMessageEntityImpl> get copyWith =>
      __$$SystemMessageEntityImplCopyWithImpl<_$SystemMessageEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SystemMessageEntityImplToJson(
      this,
    );
  }
}

abstract class _SystemMessageEntity implements SystemMessageEntity {
  const factory _SystemMessageEntity(
      {final String? cover,
      final String? title,
      final String? desc,
      final String? url}) = _$SystemMessageEntityImpl;

  factory _SystemMessageEntity.fromJson(Map<String, dynamic> json) =
      _$SystemMessageEntityImpl.fromJson;

  @override
  String? get cover;
  @override
  String? get title;
  @override
  String? get desc;
  @override
  String? get url;
  @override
  @JsonKey(ignore: true)
  _$$SystemMessageEntityImplCopyWith<_$SystemMessageEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
