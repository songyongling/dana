// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_interact_list_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MessageInteractListEntity _$MessageInteractListEntityFromJson(
    Map<String, dynamic> json) {
  return _MessageInteractListEntity.fromJson(json);
}

/// @nodoc
mixin _$MessageInteractListEntity {
  List<Datum>? get data => throw _privateConstructorUsedError;
  String? get page => throw _privateConstructorUsedError;
  String? get lastPage => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MessageInteractListEntityCopyWith<MessageInteractListEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageInteractListEntityCopyWith<$Res> {
  factory $MessageInteractListEntityCopyWith(MessageInteractListEntity value,
          $Res Function(MessageInteractListEntity) then) =
      _$MessageInteractListEntityCopyWithImpl<$Res, MessageInteractListEntity>;
  @useResult
  $Res call({List<Datum>? data, String? page, String? lastPage});
}

/// @nodoc
class _$MessageInteractListEntityCopyWithImpl<$Res,
        $Val extends MessageInteractListEntity>
    implements $MessageInteractListEntityCopyWith<$Res> {
  _$MessageInteractListEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? page = freezed,
    Object? lastPage = freezed,
  }) {
    return _then(_value.copyWith(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<Datum>?,
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as String?,
      lastPage: freezed == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MessageInteractListEntityImplCopyWith<$Res>
    implements $MessageInteractListEntityCopyWith<$Res> {
  factory _$$MessageInteractListEntityImplCopyWith(
          _$MessageInteractListEntityImpl value,
          $Res Function(_$MessageInteractListEntityImpl) then) =
      __$$MessageInteractListEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Datum>? data, String? page, String? lastPage});
}

/// @nodoc
class __$$MessageInteractListEntityImplCopyWithImpl<$Res>
    extends _$MessageInteractListEntityCopyWithImpl<$Res,
        _$MessageInteractListEntityImpl>
    implements _$$MessageInteractListEntityImplCopyWith<$Res> {
  __$$MessageInteractListEntityImplCopyWithImpl(
      _$MessageInteractListEntityImpl _value,
      $Res Function(_$MessageInteractListEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? page = freezed,
    Object? lastPage = freezed,
  }) {
    return _then(_$MessageInteractListEntityImpl(
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<Datum>?,
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as String?,
      lastPage: freezed == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageInteractListEntityImpl implements _MessageInteractListEntity {
  const _$MessageInteractListEntityImpl(
      {final List<Datum>? data, this.page, this.lastPage})
      : _data = data;

  factory _$MessageInteractListEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageInteractListEntityImplFromJson(json);

  final List<Datum>? _data;
  @override
  List<Datum>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? page;
  @override
  final String? lastPage;

  @override
  String toString() {
    return 'MessageInteractListEntity(data: $data, page: $page, lastPage: $lastPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageInteractListEntityImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.lastPage, lastPage) ||
                other.lastPage == lastPage));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_data), page, lastPage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageInteractListEntityImplCopyWith<_$MessageInteractListEntityImpl>
      get copyWith => __$$MessageInteractListEntityImplCopyWithImpl<
          _$MessageInteractListEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageInteractListEntityImplToJson(
      this,
    );
  }
}

abstract class _MessageInteractListEntity implements MessageInteractListEntity {
  const factory _MessageInteractListEntity(
      {final List<Datum>? data,
      final String? page,
      final String? lastPage}) = _$MessageInteractListEntityImpl;

  factory _MessageInteractListEntity.fromJson(Map<String, dynamic> json) =
      _$MessageInteractListEntityImpl.fromJson;

  @override
  List<Datum>? get data;
  @override
  String? get page;
  @override
  String? get lastPage;
  @override
  @JsonKey(ignore: true)
  _$$MessageInteractListEntityImplCopyWith<_$MessageInteractListEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Datum _$DatumFromJson(Map<String, dynamic> json) {
  return _Datum.fromJson(json);
}

/// @nodoc
mixin _$Datum {
  String? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;
  String? get did => throw _privateConstructorUsedError;
  Content? get content => throw _privateConstructorUsedError;
  String? get fuid => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  @JsonKey(name: 'head_img')
  String? get headImg => throw _privateConstructorUsedError;
  String? get commen => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DatumCopyWith<Datum> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DatumCopyWith<$Res> {
  factory $DatumCopyWith(Datum value, $Res Function(Datum) then) =
      _$DatumCopyWithImpl<$Res, Datum>;
  @useResult
  $Res call(
      {String? type,
      @JsonKey(name: 'created_at') String? createdAt,
      String? did,
      Content? content,
      String? fuid,
      String? nickname,
      @JsonKey(name: 'head_img') String? headImg,
      String? commen});

  $ContentCopyWith<$Res>? get content;
}

/// @nodoc
class _$DatumCopyWithImpl<$Res, $Val extends Datum>
    implements $DatumCopyWith<$Res> {
  _$DatumCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = freezed,
    Object? createdAt = freezed,
    Object? did = freezed,
    Object? content = freezed,
    Object? fuid = freezed,
    Object? nickname = freezed,
    Object? headImg = freezed,
    Object? commen = freezed,
  }) {
    return _then(_value.copyWith(
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      did: freezed == did
          ? _value.did
          : did // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as Content?,
      fuid: freezed == fuid
          ? _value.fuid
          : fuid // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      headImg: freezed == headImg
          ? _value.headImg
          : headImg // ignore: cast_nullable_to_non_nullable
              as String?,
      commen: freezed == commen
          ? _value.commen
          : commen // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ContentCopyWith<$Res>? get content {
    if (_value.content == null) {
      return null;
    }

    return $ContentCopyWith<$Res>(_value.content!, (value) {
      return _then(_value.copyWith(content: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DatumImplCopyWith<$Res> implements $DatumCopyWith<$Res> {
  factory _$$DatumImplCopyWith(
          _$DatumImpl value, $Res Function(_$DatumImpl) then) =
      __$$DatumImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? type,
      @JsonKey(name: 'created_at') String? createdAt,
      String? did,
      Content? content,
      String? fuid,
      String? nickname,
      @JsonKey(name: 'head_img') String? headImg,
      String? commen});

  @override
  $ContentCopyWith<$Res>? get content;
}

/// @nodoc
class __$$DatumImplCopyWithImpl<$Res>
    extends _$DatumCopyWithImpl<$Res, _$DatumImpl>
    implements _$$DatumImplCopyWith<$Res> {
  __$$DatumImplCopyWithImpl(
      _$DatumImpl _value, $Res Function(_$DatumImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = freezed,
    Object? createdAt = freezed,
    Object? did = freezed,
    Object? content = freezed,
    Object? fuid = freezed,
    Object? nickname = freezed,
    Object? headImg = freezed,
    Object? commen = freezed,
  }) {
    return _then(_$DatumImpl(
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      did: freezed == did
          ? _value.did
          : did // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as Content?,
      fuid: freezed == fuid
          ? _value.fuid
          : fuid // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      headImg: freezed == headImg
          ? _value.headImg
          : headImg // ignore: cast_nullable_to_non_nullable
              as String?,
      commen: freezed == commen
          ? _value.commen
          : commen // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DatumImpl implements _Datum {
  const _$DatumImpl(
      {this.type,
      @JsonKey(name: 'created_at') this.createdAt,
      this.did,
      this.content,
      this.fuid,
      this.nickname,
      @JsonKey(name: 'head_img') this.headImg,
      this.commen});

  factory _$DatumImpl.fromJson(Map<String, dynamic> json) =>
      _$$DatumImplFromJson(json);

  @override
  final String? type;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  final String? did;
  @override
  final Content? content;
  @override
  final String? fuid;
  @override
  final String? nickname;
  @override
  @JsonKey(name: 'head_img')
  final String? headImg;
  @override
  final String? commen;

  @override
  String toString() {
    return 'Datum(type: $type, createdAt: $createdAt, did: $did, content: $content, fuid: $fuid, nickname: $nickname, headImg: $headImg, commen: $commen)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DatumImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.did, did) || other.did == did) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.fuid, fuid) || other.fuid == fuid) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.headImg, headImg) || other.headImg == headImg) &&
            (identical(other.commen, commen) || other.commen == commen));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, type, createdAt, did, content,
      fuid, nickname, headImg, commen);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DatumImplCopyWith<_$DatumImpl> get copyWith =>
      __$$DatumImplCopyWithImpl<_$DatumImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DatumImplToJson(
      this,
    );
  }
}

abstract class _Datum implements Datum {
  const factory _Datum(
      {final String? type,
      @JsonKey(name: 'created_at') final String? createdAt,
      final String? did,
      final Content? content,
      final String? fuid,
      final String? nickname,
      @JsonKey(name: 'head_img') final String? headImg,
      final String? commen}) = _$DatumImpl;

  factory _Datum.fromJson(Map<String, dynamic> json) = _$DatumImpl.fromJson;

  @override
  String? get type;
  @override
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  String? get did;
  @override
  Content? get content;
  @override
  String? get fuid;
  @override
  String? get nickname;
  @override
  @JsonKey(name: 'head_img')
  String? get headImg;
  @override
  String? get commen;
  @override
  @JsonKey(ignore: true)
  _$$DatumImplCopyWith<_$DatumImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Content _$ContentFromJson(Map<String, dynamic> json) {
  return _Content.fromJson(json);
}

/// @nodoc
mixin _$Content {
  String? get msg => throw _privateConstructorUsedError;
  List<PicList>? get picList => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ContentCopyWith<Content> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContentCopyWith<$Res> {
  factory $ContentCopyWith(Content value, $Res Function(Content) then) =
      _$ContentCopyWithImpl<$Res, Content>;
  @useResult
  $Res call({String? msg, List<PicList>? picList});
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
    Object? msg = freezed,
    Object? picList = freezed,
  }) {
    return _then(_value.copyWith(
      msg: freezed == msg
          ? _value.msg
          : msg // ignore: cast_nullable_to_non_nullable
              as String?,
      picList: freezed == picList
          ? _value.picList
          : picList // ignore: cast_nullable_to_non_nullable
              as List<PicList>?,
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
  $Res call({String? msg, List<PicList>? picList});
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
    Object? msg = freezed,
    Object? picList = freezed,
  }) {
    return _then(_$ContentImpl(
      msg: freezed == msg
          ? _value.msg
          : msg // ignore: cast_nullable_to_non_nullable
              as String?,
      picList: freezed == picList
          ? _value._picList
          : picList // ignore: cast_nullable_to_non_nullable
              as List<PicList>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ContentImpl implements _Content {
  const _$ContentImpl({this.msg, final List<PicList>? picList})
      : _picList = picList;

  factory _$ContentImpl.fromJson(Map<String, dynamic> json) =>
      _$$ContentImplFromJson(json);

  @override
  final String? msg;
  final List<PicList>? _picList;
  @override
  List<PicList>? get picList {
    final value = _picList;
    if (value == null) return null;
    if (_picList is EqualUnmodifiableListView) return _picList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Content(msg: $msg, picList: $picList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.msg, msg) || other.msg == msg) &&
            const DeepCollectionEquality().equals(other._picList, _picList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, msg, const DeepCollectionEquality().hash(_picList));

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
  const factory _Content({final String? msg, final List<PicList>? picList}) =
      _$ContentImpl;

  factory _Content.fromJson(Map<String, dynamic> json) = _$ContentImpl.fromJson;

  @override
  String? get msg;
  @override
  List<PicList>? get picList;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PicList _$PicListFromJson(Map<String, dynamic> json) {
  return _PicList.fromJson(json);
}

/// @nodoc
mixin _$PicList {
  String? get url => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get size => throw _privateConstructorUsedError;
  String? get width => throw _privateConstructorUsedError;
  String? get height => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PicListCopyWith<PicList> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PicListCopyWith<$Res> {
  factory $PicListCopyWith(PicList value, $Res Function(PicList) then) =
      _$PicListCopyWithImpl<$Res, PicList>;
  @useResult
  $Res call(
      {String? url,
      String? status,
      String? size,
      String? width,
      String? height});
}

/// @nodoc
class _$PicListCopyWithImpl<$Res, $Val extends PicList>
    implements $PicListCopyWith<$Res> {
  _$PicListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = freezed,
    Object? status = freezed,
    Object? size = freezed,
    Object? width = freezed,
    Object? height = freezed,
  }) {
    return _then(_value.copyWith(
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      size: freezed == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as String?,
      width: freezed == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as String?,
      height: freezed == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PicListImplCopyWith<$Res> implements $PicListCopyWith<$Res> {
  factory _$$PicListImplCopyWith(
          _$PicListImpl value, $Res Function(_$PicListImpl) then) =
      __$$PicListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? url,
      String? status,
      String? size,
      String? width,
      String? height});
}

/// @nodoc
class __$$PicListImplCopyWithImpl<$Res>
    extends _$PicListCopyWithImpl<$Res, _$PicListImpl>
    implements _$$PicListImplCopyWith<$Res> {
  __$$PicListImplCopyWithImpl(
      _$PicListImpl _value, $Res Function(_$PicListImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = freezed,
    Object? status = freezed,
    Object? size = freezed,
    Object? width = freezed,
    Object? height = freezed,
  }) {
    return _then(_$PicListImpl(
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      size: freezed == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as String?,
      width: freezed == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as String?,
      height: freezed == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PicListImpl implements _PicList {
  const _$PicListImpl(
      {this.url, this.status, this.size, this.width, this.height});

  factory _$PicListImpl.fromJson(Map<String, dynamic> json) =>
      _$$PicListImplFromJson(json);

  @override
  final String? url;
  @override
  final String? status;
  @override
  final String? size;
  @override
  final String? width;
  @override
  final String? height;

  @override
  String toString() {
    return 'PicList(url: $url, status: $status, size: $size, width: $width, height: $height)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PicListImpl &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, url, status, size, width, height);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PicListImplCopyWith<_$PicListImpl> get copyWith =>
      __$$PicListImplCopyWithImpl<_$PicListImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PicListImplToJson(
      this,
    );
  }
}

abstract class _PicList implements PicList {
  const factory _PicList(
      {final String? url,
      final String? status,
      final String? size,
      final String? width,
      final String? height}) = _$PicListImpl;

  factory _PicList.fromJson(Map<String, dynamic> json) = _$PicListImpl.fromJson;

  @override
  String? get url;
  @override
  String? get status;
  @override
  String? get size;
  @override
  String? get width;
  @override
  String? get height;
  @override
  @JsonKey(ignore: true)
  _$$PicListImplCopyWith<_$PicListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
