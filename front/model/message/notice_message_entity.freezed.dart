// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_message_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NoticeMessageEntity _$NoticeMessageEntityFromJson(Map<String, dynamic> json) {
  return _NoticeMessageEntity.fromJson(json);
}

/// @nodoc
mixin _$NoticeMessageEntity {
  String? get desc => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  @JsonKey(name: 'underline_msg')
  String? get underlineMsg => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NoticeMessageEntityCopyWith<NoticeMessageEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NoticeMessageEntityCopyWith<$Res> {
  factory $NoticeMessageEntityCopyWith(
          NoticeMessageEntity value, $Res Function(NoticeMessageEntity) then) =
      _$NoticeMessageEntityCopyWithImpl<$Res, NoticeMessageEntity>;
  @useResult
  $Res call(
      {String? desc,
      String? url,
      @JsonKey(name: 'underline_msg') String? underlineMsg});
}

/// @nodoc
class _$NoticeMessageEntityCopyWithImpl<$Res, $Val extends NoticeMessageEntity>
    implements $NoticeMessageEntityCopyWith<$Res> {
  _$NoticeMessageEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? desc = freezed,
    Object? url = freezed,
    Object? underlineMsg = freezed,
  }) {
    return _then(_value.copyWith(
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      underlineMsg: freezed == underlineMsg
          ? _value.underlineMsg
          : underlineMsg // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NoticeMessageEntityImplCopyWith<$Res>
    implements $NoticeMessageEntityCopyWith<$Res> {
  factory _$$NoticeMessageEntityImplCopyWith(_$NoticeMessageEntityImpl value,
          $Res Function(_$NoticeMessageEntityImpl) then) =
      __$$NoticeMessageEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? desc,
      String? url,
      @JsonKey(name: 'underline_msg') String? underlineMsg});
}

/// @nodoc
class __$$NoticeMessageEntityImplCopyWithImpl<$Res>
    extends _$NoticeMessageEntityCopyWithImpl<$Res, _$NoticeMessageEntityImpl>
    implements _$$NoticeMessageEntityImplCopyWith<$Res> {
  __$$NoticeMessageEntityImplCopyWithImpl(_$NoticeMessageEntityImpl _value,
      $Res Function(_$NoticeMessageEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? desc = freezed,
    Object? url = freezed,
    Object? underlineMsg = freezed,
  }) {
    return _then(_$NoticeMessageEntityImpl(
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      underlineMsg: freezed == underlineMsg
          ? _value.underlineMsg
          : underlineMsg // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NoticeMessageEntityImpl implements _NoticeMessageEntity {
  const _$NoticeMessageEntityImpl(
      {this.desc, this.url, @JsonKey(name: 'underline_msg') this.underlineMsg});

  factory _$NoticeMessageEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$NoticeMessageEntityImplFromJson(json);

  @override
  final String? desc;
  @override
  final String? url;
  @override
  @JsonKey(name: 'underline_msg')
  final String? underlineMsg;

  @override
  String toString() {
    return 'NoticeMessageEntity(desc: $desc, url: $url, underlineMsg: $underlineMsg)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NoticeMessageEntityImpl &&
            (identical(other.desc, desc) || other.desc == desc) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.underlineMsg, underlineMsg) ||
                other.underlineMsg == underlineMsg));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, desc, url, underlineMsg);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NoticeMessageEntityImplCopyWith<_$NoticeMessageEntityImpl> get copyWith =>
      __$$NoticeMessageEntityImplCopyWithImpl<_$NoticeMessageEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NoticeMessageEntityImplToJson(
      this,
    );
  }
}

abstract class _NoticeMessageEntity implements NoticeMessageEntity {
  const factory _NoticeMessageEntity(
          {final String? desc,
          final String? url,
          @JsonKey(name: 'underline_msg') final String? underlineMsg}) =
      _$NoticeMessageEntityImpl;

  factory _NoticeMessageEntity.fromJson(Map<String, dynamic> json) =
      _$NoticeMessageEntityImpl.fromJson;

  @override
  String? get desc;
  @override
  String? get url;
  @override
  @JsonKey(name: 'underline_msg')
  String? get underlineMsg;
  @override
  @JsonKey(ignore: true)
  _$$NoticeMessageEntityImplCopyWith<_$NoticeMessageEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
