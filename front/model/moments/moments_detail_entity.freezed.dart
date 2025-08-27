// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moments_detail_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MomentsDetailEntity _$MomentsDetailEntityFromJson(Map<String, dynamic> json) {
  return _MomentsDetailEntity.fromJson(json);
}

/// @nodoc
mixin _$MomentsDetailEntity {
  Info? get info =>
      throw _privateConstructorUsedError; // @deprecated @JsonKey(name: "comment_list") List<CommentList>? commentList,
  @JsonKey(name: "is_follow")
  String? get isFollow => throw _privateConstructorUsedError;
  @JsonKey(name: "is_live")
  String? get isLive => throw _privateConstructorUsedError;
  @JsonKey(name: "is_like")
  String? get isLike => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MomentsDetailEntityCopyWith<MomentsDetailEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MomentsDetailEntityCopyWith<$Res> {
  factory $MomentsDetailEntityCopyWith(
          MomentsDetailEntity value, $Res Function(MomentsDetailEntity) then) =
      _$MomentsDetailEntityCopyWithImpl<$Res, MomentsDetailEntity>;
  @useResult
  $Res call(
      {Info? info,
      @JsonKey(name: "is_follow") String? isFollow,
      @JsonKey(name: "is_live") String? isLive,
      @JsonKey(name: "is_like") String? isLike});

  $InfoCopyWith<$Res>? get info;
}

/// @nodoc
class _$MomentsDetailEntityCopyWithImpl<$Res, $Val extends MomentsDetailEntity>
    implements $MomentsDetailEntityCopyWith<$Res> {
  _$MomentsDetailEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? info = freezed,
    Object? isFollow = freezed,
    Object? isLive = freezed,
    Object? isLike = freezed,
  }) {
    return _then(_value.copyWith(
      info: freezed == info
          ? _value.info
          : info // ignore: cast_nullable_to_non_nullable
              as Info?,
      isFollow: freezed == isFollow
          ? _value.isFollow
          : isFollow // ignore: cast_nullable_to_non_nullable
              as String?,
      isLive: freezed == isLive
          ? _value.isLive
          : isLive // ignore: cast_nullable_to_non_nullable
              as String?,
      isLike: freezed == isLike
          ? _value.isLike
          : isLike // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $InfoCopyWith<$Res>? get info {
    if (_value.info == null) {
      return null;
    }

    return $InfoCopyWith<$Res>(_value.info!, (value) {
      return _then(_value.copyWith(info: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MomentsDetailEntityImplCopyWith<$Res>
    implements $MomentsDetailEntityCopyWith<$Res> {
  factory _$$MomentsDetailEntityImplCopyWith(_$MomentsDetailEntityImpl value,
          $Res Function(_$MomentsDetailEntityImpl) then) =
      __$$MomentsDetailEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Info? info,
      @JsonKey(name: "is_follow") String? isFollow,
      @JsonKey(name: "is_live") String? isLive,
      @JsonKey(name: "is_like") String? isLike});

  @override
  $InfoCopyWith<$Res>? get info;
}

/// @nodoc
class __$$MomentsDetailEntityImplCopyWithImpl<$Res>
    extends _$MomentsDetailEntityCopyWithImpl<$Res, _$MomentsDetailEntityImpl>
    implements _$$MomentsDetailEntityImplCopyWith<$Res> {
  __$$MomentsDetailEntityImplCopyWithImpl(_$MomentsDetailEntityImpl _value,
      $Res Function(_$MomentsDetailEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? info = freezed,
    Object? isFollow = freezed,
    Object? isLive = freezed,
    Object? isLike = freezed,
  }) {
    return _then(_$MomentsDetailEntityImpl(
      info: freezed == info
          ? _value.info
          : info // ignore: cast_nullable_to_non_nullable
              as Info?,
      isFollow: freezed == isFollow
          ? _value.isFollow
          : isFollow // ignore: cast_nullable_to_non_nullable
              as String?,
      isLive: freezed == isLive
          ? _value.isLive
          : isLive // ignore: cast_nullable_to_non_nullable
              as String?,
      isLike: freezed == isLike
          ? _value.isLike
          : isLike // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MomentsDetailEntityImpl implements _MomentsDetailEntity {
  const _$MomentsDetailEntityImpl(
      {this.info,
      @JsonKey(name: "is_follow") this.isFollow,
      @JsonKey(name: "is_live") this.isLive,
      @JsonKey(name: "is_like") this.isLike});

  factory _$MomentsDetailEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$MomentsDetailEntityImplFromJson(json);

  @override
  final Info? info;
// @deprecated @JsonKey(name: "comment_list") List<CommentList>? commentList,
  @override
  @JsonKey(name: "is_follow")
  final String? isFollow;
  @override
  @JsonKey(name: "is_live")
  final String? isLive;
  @override
  @JsonKey(name: "is_like")
  final String? isLike;

  @override
  String toString() {
    return 'MomentsDetailEntity(info: $info, isFollow: $isFollow, isLive: $isLive, isLike: $isLike)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MomentsDetailEntityImpl &&
            (identical(other.info, info) || other.info == info) &&
            (identical(other.isFollow, isFollow) ||
                other.isFollow == isFollow) &&
            (identical(other.isLive, isLive) || other.isLive == isLive) &&
            (identical(other.isLike, isLike) || other.isLike == isLike));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, info, isFollow, isLive, isLike);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MomentsDetailEntityImplCopyWith<_$MomentsDetailEntityImpl> get copyWith =>
      __$$MomentsDetailEntityImplCopyWithImpl<_$MomentsDetailEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MomentsDetailEntityImplToJson(
      this,
    );
  }
}

abstract class _MomentsDetailEntity implements MomentsDetailEntity {
  const factory _MomentsDetailEntity(
          {final Info? info,
          @JsonKey(name: "is_follow") final String? isFollow,
          @JsonKey(name: "is_live") final String? isLive,
          @JsonKey(name: "is_like") final String? isLike}) =
      _$MomentsDetailEntityImpl;

  factory _MomentsDetailEntity.fromJson(Map<String, dynamic> json) =
      _$MomentsDetailEntityImpl.fromJson;

  @override
  Info? get info;
  @override // @deprecated @JsonKey(name: "comment_list") List<CommentList>? commentList,
  @JsonKey(name: "is_follow")
  String? get isFollow;
  @override
  @JsonKey(name: "is_live")
  String? get isLive;
  @override
  @JsonKey(name: "is_like")
  String? get isLike;
  @override
  @JsonKey(ignore: true)
  _$$MomentsDetailEntityImplCopyWith<_$MomentsDetailEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Info _$InfoFromJson(Map<String, dynamic> json) {
  return _Info.fromJson(json);
}

/// @nodoc
mixin _$Info {
  String? get id => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;
  String? get priv => throw _privateConstructorUsedError;
  Content? get content => throw _privateConstructorUsedError;
  @JsonKey(name: "comment_num")
  String? get commentNum => throw _privateConstructorUsedError;
  @JsonKey(name: "like_num")
  String? get likeNum => throw _privateConstructorUsedError;
  String? get ip => throw _privateConstructorUsedError;
  String? get sort => throw _privateConstructorUsedError;
  @JsonKey(name: "dynamic_status")
  String? get dynamicStatus => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  String? get updatedAt => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InfoCopyWith<Info> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InfoCopyWith<$Res> {
  factory $InfoCopyWith(Info value, $Res Function(Info) then) =
      _$InfoCopyWithImpl<$Res, Info>;
  @useResult
  $Res call(
      {String? id,
      String? uid,
      String? priv,
      Content? content,
      @JsonKey(name: "comment_num") String? commentNum,
      @JsonKey(name: "like_num") String? likeNum,
      String? ip,
      String? sort,
      @JsonKey(name: "dynamic_status") String? dynamicStatus,
      @JsonKey(name: "created_at") String? createdAt,
      @JsonKey(name: "updated_at") String? updatedAt,
      String? nickname,
      String? avatar});

  $ContentCopyWith<$Res>? get content;
}

/// @nodoc
class _$InfoCopyWithImpl<$Res, $Val extends Info>
    implements $InfoCopyWith<$Res> {
  _$InfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? uid = freezed,
    Object? priv = freezed,
    Object? content = freezed,
    Object? commentNum = freezed,
    Object? likeNum = freezed,
    Object? ip = freezed,
    Object? sort = freezed,
    Object? dynamicStatus = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      priv: freezed == priv
          ? _value.priv
          : priv // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as Content?,
      commentNum: freezed == commentNum
          ? _value.commentNum
          : commentNum // ignore: cast_nullable_to_non_nullable
              as String?,
      likeNum: freezed == likeNum
          ? _value.likeNum
          : likeNum // ignore: cast_nullable_to_non_nullable
              as String?,
      ip: freezed == ip
          ? _value.ip
          : ip // ignore: cast_nullable_to_non_nullable
              as String?,
      sort: freezed == sort
          ? _value.sort
          : sort // ignore: cast_nullable_to_non_nullable
              as String?,
      dynamicStatus: freezed == dynamicStatus
          ? _value.dynamicStatus
          : dynamicStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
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
abstract class _$$InfoImplCopyWith<$Res> implements $InfoCopyWith<$Res> {
  factory _$$InfoImplCopyWith(
          _$InfoImpl value, $Res Function(_$InfoImpl) then) =
      __$$InfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? uid,
      String? priv,
      Content? content,
      @JsonKey(name: "comment_num") String? commentNum,
      @JsonKey(name: "like_num") String? likeNum,
      String? ip,
      String? sort,
      @JsonKey(name: "dynamic_status") String? dynamicStatus,
      @JsonKey(name: "created_at") String? createdAt,
      @JsonKey(name: "updated_at") String? updatedAt,
      String? nickname,
      String? avatar});

  @override
  $ContentCopyWith<$Res>? get content;
}

/// @nodoc
class __$$InfoImplCopyWithImpl<$Res>
    extends _$InfoCopyWithImpl<$Res, _$InfoImpl>
    implements _$$InfoImplCopyWith<$Res> {
  __$$InfoImplCopyWithImpl(_$InfoImpl _value, $Res Function(_$InfoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? uid = freezed,
    Object? priv = freezed,
    Object? content = freezed,
    Object? commentNum = freezed,
    Object? likeNum = freezed,
    Object? ip = freezed,
    Object? sort = freezed,
    Object? dynamicStatus = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
  }) {
    return _then(_$InfoImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      priv: freezed == priv
          ? _value.priv
          : priv // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as Content?,
      commentNum: freezed == commentNum
          ? _value.commentNum
          : commentNum // ignore: cast_nullable_to_non_nullable
              as String?,
      likeNum: freezed == likeNum
          ? _value.likeNum
          : likeNum // ignore: cast_nullable_to_non_nullable
              as String?,
      ip: freezed == ip
          ? _value.ip
          : ip // ignore: cast_nullable_to_non_nullable
              as String?,
      sort: freezed == sort
          ? _value.sort
          : sort // ignore: cast_nullable_to_non_nullable
              as String?,
      dynamicStatus: freezed == dynamicStatus
          ? _value.dynamicStatus
          : dynamicStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InfoImpl implements _Info {
  const _$InfoImpl(
      {this.id,
      this.uid,
      this.priv,
      this.content,
      @JsonKey(name: "comment_num") this.commentNum,
      @JsonKey(name: "like_num") this.likeNum,
      this.ip,
      this.sort,
      @JsonKey(name: "dynamic_status") this.dynamicStatus,
      @JsonKey(name: "created_at") this.createdAt,
      @JsonKey(name: "updated_at") this.updatedAt,
      this.nickname,
      this.avatar});

  factory _$InfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$InfoImplFromJson(json);

  @override
  final String? id;
  @override
  final String? uid;
  @override
  final String? priv;
  @override
  final Content? content;
  @override
  @JsonKey(name: "comment_num")
  final String? commentNum;
  @override
  @JsonKey(name: "like_num")
  final String? likeNum;
  @override
  final String? ip;
  @override
  final String? sort;
  @override
  @JsonKey(name: "dynamic_status")
  final String? dynamicStatus;
  @override
  @JsonKey(name: "created_at")
  final String? createdAt;
  @override
  @JsonKey(name: "updated_at")
  final String? updatedAt;
  @override
  final String? nickname;
  @override
  final String? avatar;

  @override
  String toString() {
    return 'Info(id: $id, uid: $uid, priv: $priv, content: $content, commentNum: $commentNum, likeNum: $likeNum, ip: $ip, sort: $sort, dynamicStatus: $dynamicStatus, createdAt: $createdAt, updatedAt: $updatedAt, nickname: $nickname, avatar: $avatar)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InfoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.priv, priv) || other.priv == priv) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.commentNum, commentNum) ||
                other.commentNum == commentNum) &&
            (identical(other.likeNum, likeNum) || other.likeNum == likeNum) &&
            (identical(other.ip, ip) || other.ip == ip) &&
            (identical(other.sort, sort) || other.sort == sort) &&
            (identical(other.dynamicStatus, dynamicStatus) ||
                other.dynamicStatus == dynamicStatus) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.avatar, avatar) || other.avatar == avatar));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      uid,
      priv,
      content,
      commentNum,
      likeNum,
      ip,
      sort,
      dynamicStatus,
      createdAt,
      updatedAt,
      nickname,
      avatar);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InfoImplCopyWith<_$InfoImpl> get copyWith =>
      __$$InfoImplCopyWithImpl<_$InfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InfoImplToJson(
      this,
    );
  }
}

abstract class _Info implements Info {
  const factory _Info(
      {final String? id,
      final String? uid,
      final String? priv,
      final Content? content,
      @JsonKey(name: "comment_num") final String? commentNum,
      @JsonKey(name: "like_num") final String? likeNum,
      final String? ip,
      final String? sort,
      @JsonKey(name: "dynamic_status") final String? dynamicStatus,
      @JsonKey(name: "created_at") final String? createdAt,
      @JsonKey(name: "updated_at") final String? updatedAt,
      final String? nickname,
      final String? avatar}) = _$InfoImpl;

  factory _Info.fromJson(Map<String, dynamic> json) = _$InfoImpl.fromJson;

  @override
  String? get id;
  @override
  String? get uid;
  @override
  String? get priv;
  @override
  Content? get content;
  @override
  @JsonKey(name: "comment_num")
  String? get commentNum;
  @override
  @JsonKey(name: "like_num")
  String? get likeNum;
  @override
  String? get ip;
  @override
  String? get sort;
  @override
  @JsonKey(name: "dynamic_status")
  String? get dynamicStatus;
  @override
  @JsonKey(name: "created_at")
  String? get createdAt;
  @override
  @JsonKey(name: "updated_at")
  String? get updatedAt;
  @override
  String? get nickname;
  @override
  String? get avatar;
  @override
  @JsonKey(ignore: true)
  _$$InfoImplCopyWith<_$InfoImpl> get copyWith =>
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

CommentListEntity _$CommentListEntityFromJson(Map<String, dynamic> json) {
  return _CommentListEntity.fromJson(json);
}

/// @nodoc
mixin _$CommentListEntity {
  @JsonKey(name: "comment_list")
  List<CommentList>? get commentList => throw _privateConstructorUsedError;
  @JsonKey(name: "comment_total_page")
  String? get commentTotalPage => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommentListEntityCopyWith<CommentListEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentListEntityCopyWith<$Res> {
  factory $CommentListEntityCopyWith(
          CommentListEntity value, $Res Function(CommentListEntity) then) =
      _$CommentListEntityCopyWithImpl<$Res, CommentListEntity>;
  @useResult
  $Res call(
      {@JsonKey(name: "comment_list") List<CommentList>? commentList,
      @JsonKey(name: "comment_total_page") String? commentTotalPage});
}

/// @nodoc
class _$CommentListEntityCopyWithImpl<$Res, $Val extends CommentListEntity>
    implements $CommentListEntityCopyWith<$Res> {
  _$CommentListEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? commentList = freezed,
    Object? commentTotalPage = freezed,
  }) {
    return _then(_value.copyWith(
      commentList: freezed == commentList
          ? _value.commentList
          : commentList // ignore: cast_nullable_to_non_nullable
              as List<CommentList>?,
      commentTotalPage: freezed == commentTotalPage
          ? _value.commentTotalPage
          : commentTotalPage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommentListEntityImplCopyWith<$Res>
    implements $CommentListEntityCopyWith<$Res> {
  factory _$$CommentListEntityImplCopyWith(_$CommentListEntityImpl value,
          $Res Function(_$CommentListEntityImpl) then) =
      __$$CommentListEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "comment_list") List<CommentList>? commentList,
      @JsonKey(name: "comment_total_page") String? commentTotalPage});
}

/// @nodoc
class __$$CommentListEntityImplCopyWithImpl<$Res>
    extends _$CommentListEntityCopyWithImpl<$Res, _$CommentListEntityImpl>
    implements _$$CommentListEntityImplCopyWith<$Res> {
  __$$CommentListEntityImplCopyWithImpl(_$CommentListEntityImpl _value,
      $Res Function(_$CommentListEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? commentList = freezed,
    Object? commentTotalPage = freezed,
  }) {
    return _then(_$CommentListEntityImpl(
      commentList: freezed == commentList
          ? _value.commentList
          : commentList // ignore: cast_nullable_to_non_nullable
              as List<CommentList>?,
      commentTotalPage: freezed == commentTotalPage
          ? _value.commentTotalPage
          : commentTotalPage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommentListEntityImpl implements _CommentListEntity {
  const _$CommentListEntityImpl(
      {@JsonKey(name: "comment_list") this.commentList,
      @JsonKey(name: "comment_total_page") this.commentTotalPage});

  factory _$CommentListEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentListEntityImplFromJson(json);

  @override
  @JsonKey(name: "comment_list")
  final List<CommentList>? commentList;
  @override
  @JsonKey(name: "comment_total_page")
  final String? commentTotalPage;

  @override
  String toString() {
    return 'CommentListEntity(commentList: $commentList, commentTotalPage: $commentTotalPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentListEntityImpl &&
            const DeepCollectionEquality()
                .equals(other.commentList, commentList) &&
            (identical(other.commentTotalPage, commentTotalPage) ||
                other.commentTotalPage == commentTotalPage));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(commentList), commentTotalPage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentListEntityImplCopyWith<_$CommentListEntityImpl> get copyWith =>
      __$$CommentListEntityImplCopyWithImpl<_$CommentListEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentListEntityImplToJson(
      this,
    );
  }
}

abstract class _CommentListEntity implements CommentListEntity {
  const factory _CommentListEntity(
      {@JsonKey(name: "comment_list") final List<CommentList>? commentList,
      @JsonKey(name: "comment_total_page")
      final String? commentTotalPage}) = _$CommentListEntityImpl;

  factory _CommentListEntity.fromJson(Map<String, dynamic> json) =
      _$CommentListEntityImpl.fromJson;

  @override
  @JsonKey(name: "comment_list")
  List<CommentList>? get commentList;
  @override
  @JsonKey(name: "comment_total_page")
  String? get commentTotalPage;
  @override
  @JsonKey(ignore: true)
  _$$CommentListEntityImplCopyWith<_$CommentListEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CommentList _$CommentListFromJson(Map<String, dynamic> json) {
  return _CommentList.fromJson(json);
}

/// @nodoc
mixin _$CommentList {
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "dynamic_id")
  String? get dynamicId => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;
  String? get content => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  String? get createdAt => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommentListCopyWith<CommentList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentListCopyWith<$Res> {
  factory $CommentListCopyWith(
          CommentList value, $Res Function(CommentList) then) =
      _$CommentListCopyWithImpl<$Res, CommentList>;
  @useResult
  $Res call(
      {String? id,
      @JsonKey(name: "dynamic_id") String? dynamicId,
      String? uid,
      String? content,
      @JsonKey(name: "created_at") String? createdAt,
      String? nickname,
      String? avatar});
}

/// @nodoc
class _$CommentListCopyWithImpl<$Res, $Val extends CommentList>
    implements $CommentListCopyWith<$Res> {
  _$CommentListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? dynamicId = freezed,
    Object? uid = freezed,
    Object? content = freezed,
    Object? createdAt = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      dynamicId: freezed == dynamicId
          ? _value.dynamicId
          : dynamicId // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommentListImplCopyWith<$Res>
    implements $CommentListCopyWith<$Res> {
  factory _$$CommentListImplCopyWith(
          _$CommentListImpl value, $Res Function(_$CommentListImpl) then) =
      __$$CommentListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      @JsonKey(name: "dynamic_id") String? dynamicId,
      String? uid,
      String? content,
      @JsonKey(name: "created_at") String? createdAt,
      String? nickname,
      String? avatar});
}

/// @nodoc
class __$$CommentListImplCopyWithImpl<$Res>
    extends _$CommentListCopyWithImpl<$Res, _$CommentListImpl>
    implements _$$CommentListImplCopyWith<$Res> {
  __$$CommentListImplCopyWithImpl(
      _$CommentListImpl _value, $Res Function(_$CommentListImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? dynamicId = freezed,
    Object? uid = freezed,
    Object? content = freezed,
    Object? createdAt = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
  }) {
    return _then(_$CommentListImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      dynamicId: freezed == dynamicId
          ? _value.dynamicId
          : dynamicId // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommentListImpl implements _CommentList {
  const _$CommentListImpl(
      {this.id,
      @JsonKey(name: "dynamic_id") this.dynamicId,
      this.uid,
      this.content,
      @JsonKey(name: "created_at") this.createdAt,
      this.nickname,
      this.avatar});

  factory _$CommentListImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentListImplFromJson(json);

  @override
  final String? id;
  @override
  @JsonKey(name: "dynamic_id")
  final String? dynamicId;
  @override
  final String? uid;
  @override
  final String? content;
  @override
  @JsonKey(name: "created_at")
  final String? createdAt;
  @override
  final String? nickname;
  @override
  final String? avatar;

  @override
  String toString() {
    return 'CommentList(id: $id, dynamicId: $dynamicId, uid: $uid, content: $content, createdAt: $createdAt, nickname: $nickname, avatar: $avatar)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentListImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.dynamicId, dynamicId) ||
                other.dynamicId == dynamicId) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.avatar, avatar) || other.avatar == avatar));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, dynamicId, uid, content, createdAt, nickname, avatar);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentListImplCopyWith<_$CommentListImpl> get copyWith =>
      __$$CommentListImplCopyWithImpl<_$CommentListImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentListImplToJson(
      this,
    );
  }
}

abstract class _CommentList implements CommentList {
  const factory _CommentList(
      {final String? id,
      @JsonKey(name: "dynamic_id") final String? dynamicId,
      final String? uid,
      final String? content,
      @JsonKey(name: "created_at") final String? createdAt,
      final String? nickname,
      final String? avatar}) = _$CommentListImpl;

  factory _CommentList.fromJson(Map<String, dynamic> json) =
      _$CommentListImpl.fromJson;

  @override
  String? get id;
  @override
  @JsonKey(name: "dynamic_id")
  String? get dynamicId;
  @override
  String? get uid;
  @override
  String? get content;
  @override
  @JsonKey(name: "created_at")
  String? get createdAt;
  @override
  String? get nickname;
  @override
  String? get avatar;
  @override
  @JsonKey(ignore: true)
  _$$CommentListImplCopyWith<_$CommentListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
