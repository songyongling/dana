// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_new_person_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MessageNewPersonEntity _$MessageNewPersonEntityFromJson(
    Map<String, dynamic> json) {
  return _MessageNewPersonEntity.fromJson(json);
}

/// @nodoc
mixin _$MessageNewPersonEntity {
  String? get page => throw _privateConstructorUsedError;
  String? get lastPage => throw _privateConstructorUsedError;
  List<Content>? get content => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MessageNewPersonEntityCopyWith<MessageNewPersonEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageNewPersonEntityCopyWith<$Res> {
  factory $MessageNewPersonEntityCopyWith(MessageNewPersonEntity value,
          $Res Function(MessageNewPersonEntity) then) =
      _$MessageNewPersonEntityCopyWithImpl<$Res, MessageNewPersonEntity>;
  @useResult
  $Res call({String? page, String? lastPage, List<Content>? content});
}

/// @nodoc
class _$MessageNewPersonEntityCopyWithImpl<$Res,
        $Val extends MessageNewPersonEntity>
    implements $MessageNewPersonEntityCopyWith<$Res> {
  _$MessageNewPersonEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? lastPage = freezed,
    Object? content = freezed,
  }) {
    return _then(_value.copyWith(
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as String?,
      lastPage: freezed == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as List<Content>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MessageNewPersonEntityImplCopyWith<$Res>
    implements $MessageNewPersonEntityCopyWith<$Res> {
  factory _$$MessageNewPersonEntityImplCopyWith(
          _$MessageNewPersonEntityImpl value,
          $Res Function(_$MessageNewPersonEntityImpl) then) =
      __$$MessageNewPersonEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? page, String? lastPage, List<Content>? content});
}

/// @nodoc
class __$$MessageNewPersonEntityImplCopyWithImpl<$Res>
    extends _$MessageNewPersonEntityCopyWithImpl<$Res,
        _$MessageNewPersonEntityImpl>
    implements _$$MessageNewPersonEntityImplCopyWith<$Res> {
  __$$MessageNewPersonEntityImplCopyWithImpl(
      _$MessageNewPersonEntityImpl _value,
      $Res Function(_$MessageNewPersonEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? lastPage = freezed,
    Object? content = freezed,
  }) {
    return _then(_$MessageNewPersonEntityImpl(
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as String?,
      lastPage: freezed == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value._content
          : content // ignore: cast_nullable_to_non_nullable
              as List<Content>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageNewPersonEntityImpl implements _MessageNewPersonEntity {
  const _$MessageNewPersonEntityImpl(
      {this.page, this.lastPage, final List<Content>? content})
      : _content = content;

  factory _$MessageNewPersonEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageNewPersonEntityImplFromJson(json);

  @override
  final String? page;
  @override
  final String? lastPage;
  final List<Content>? _content;
  @override
  List<Content>? get content {
    final value = _content;
    if (value == null) return null;
    if (_content is EqualUnmodifiableListView) return _content;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'MessageNewPersonEntity(page: $page, lastPage: $lastPage, content: $content)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageNewPersonEntityImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.lastPage, lastPage) ||
                other.lastPage == lastPage) &&
            const DeepCollectionEquality().equals(other._content, _content));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, page, lastPage,
      const DeepCollectionEquality().hash(_content));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageNewPersonEntityImplCopyWith<_$MessageNewPersonEntityImpl>
      get copyWith => __$$MessageNewPersonEntityImplCopyWithImpl<
          _$MessageNewPersonEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageNewPersonEntityImplToJson(
      this,
    );
  }
}

abstract class _MessageNewPersonEntity implements MessageNewPersonEntity {
  const factory _MessageNewPersonEntity(
      {final String? page,
      final String? lastPage,
      final List<Content>? content}) = _$MessageNewPersonEntityImpl;

  factory _MessageNewPersonEntity.fromJson(Map<String, dynamic> json) =
      _$MessageNewPersonEntityImpl.fromJson;

  @override
  String? get page;
  @override
  String? get lastPage;
  @override
  List<Content>? get content;
  @override
  @JsonKey(ignore: true)
  _$$MessageNewPersonEntityImplCopyWith<_$MessageNewPersonEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Content _$ContentFromJson(Map<String, dynamic> json) {
  return _Content.fromJson(json);
}

/// @nodoc
mixin _$Content {
  String? get uid => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  @JsonKey(name: 'head_img')
  String? get headImg => throw _privateConstructorUsedError;
  String? get sex => throw _privateConstructorUsedError;
  String? get coinrank => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ContentCopyWith<Content> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContentCopyWith<$Res> {
  factory $ContentCopyWith(Content value, $Res Function(Content) then) =
      _$ContentCopyWithImpl<$Res, Content>;
  @useResult
  $Res call(
      {String? uid,
      String? nickname,
      @JsonKey(name: 'head_img') String? headImg,
      String? sex,
      String? coinrank});
}

/// @nodoc
class _$ContentCopyWithImpl<$Res, $Val extends Content>
    implements $ContentCopyWith<$Res> {
  _$ContentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? nickname = freezed,
    Object? headImg = freezed,
    Object? sex = freezed,
    Object? coinrank = freezed,
  }) {
    return _then(_value.copyWith(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      headImg: freezed == headImg
          ? _value.headImg
          : headImg // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: freezed == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as String?,
      coinrank: freezed == coinrank
          ? _value.coinrank
          : coinrank // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res> implements $ContentCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? uid,
      String? nickname,
      @JsonKey(name: 'head_img') String? headImg,
      String? sex,
      String? coinrank});
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$ContentCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? nickname = freezed,
    Object? headImg = freezed,
    Object? sex = freezed,
    Object? coinrank = freezed,
  }) {
    return _then(_$ContentImpl(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      headImg: freezed == headImg
          ? _value.headImg
          : headImg // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: freezed == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as String?,
      coinrank: freezed == coinrank
          ? _value.coinrank
          : coinrank // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ContentImpl implements _Content {
  const _$ContentImpl(
      {this.uid,
      this.nickname,
      @JsonKey(name: 'head_img') this.headImg,
      this.sex,
      this.coinrank});

  factory _$ContentImpl.fromJson(Map<String, dynamic> json) =>
      _$$ContentImplFromJson(json);

  @override
  final String? uid;
  @override
  final String? nickname;
  @override
  @JsonKey(name: 'head_img')
  final String? headImg;
  @override
  final String? sex;
  @override
  final String? coinrank;

  @override
  String toString() {
    return 'Content(uid: $uid, nickname: $nickname, headImg: $headImg, sex: $sex, coinrank: $coinrank)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.headImg, headImg) || other.headImg == headImg) &&
            (identical(other.sex, sex) || other.sex == sex) &&
            (identical(other.coinrank, coinrank) ||
                other.coinrank == coinrank));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, uid, nickname, headImg, sex, coinrank);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ContentImplToJson(
      this,
    );
  }
}

abstract class _Content implements Content {
  const factory _Content(
      {final String? uid,
      final String? nickname,
      @JsonKey(name: 'head_img') final String? headImg,
      final String? sex,
      final String? coinrank}) = _$ContentImpl;

  factory _Content.fromJson(Map<String, dynamic> json) = _$ContentImpl.fromJson;

  @override
  String? get uid;
  @override
  String? get nickname;
  @override
  @JsonKey(name: 'head_img')
  String? get headImg;
  @override
  String? get sex;
  @override
  String? get coinrank;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
