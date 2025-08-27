// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moments_list_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MomentsListEntity _$MomentsListEntityFromJson(Map<String, dynamic> json) {
  return _MomentsListEntity.fromJson(json);
}

/// @nodoc
mixin _$MomentsListEntity {
  String? get self => throw _privateConstructorUsedError;
  String? get page => throw _privateConstructorUsedError;
  String? get totalPage => throw _privateConstructorUsedError;
  List<ListElement>? get list => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MomentsListEntityCopyWith<MomentsListEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MomentsListEntityCopyWith<$Res> {
  factory $MomentsListEntityCopyWith(
          MomentsListEntity value, $Res Function(MomentsListEntity) then) =
      _$MomentsListEntityCopyWithImpl<$Res, MomentsListEntity>;
  @useResult
  $Res call(
      {String? self, String? page, String? totalPage, List<ListElement>? list});
}

/// @nodoc
class _$MomentsListEntityCopyWithImpl<$Res, $Val extends MomentsListEntity>
    implements $MomentsListEntityCopyWith<$Res> {
  _$MomentsListEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? self = freezed,
    Object? page = freezed,
    Object? totalPage = freezed,
    Object? list = freezed,
  }) {
    return _then(_value.copyWith(
      self: freezed == self
          ? _value.self
          : self // ignore: cast_nullable_to_non_nullable
              as String?,
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as String?,
      totalPage: freezed == totalPage
          ? _value.totalPage
          : totalPage // ignore: cast_nullable_to_non_nullable
              as String?,
      list: freezed == list
          ? _value.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ListElement>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MomentsListEntityImplCopyWith<$Res>
    implements $MomentsListEntityCopyWith<$Res> {
  factory _$$MomentsListEntityImplCopyWith(_$MomentsListEntityImpl value,
          $Res Function(_$MomentsListEntityImpl) then) =
      __$$MomentsListEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? self, String? page, String? totalPage, List<ListElement>? list});
}

/// @nodoc
class __$$MomentsListEntityImplCopyWithImpl<$Res>
    extends _$MomentsListEntityCopyWithImpl<$Res, _$MomentsListEntityImpl>
    implements _$$MomentsListEntityImplCopyWith<$Res> {
  __$$MomentsListEntityImplCopyWithImpl(_$MomentsListEntityImpl _value,
      $Res Function(_$MomentsListEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? self = freezed,
    Object? page = freezed,
    Object? totalPage = freezed,
    Object? list = freezed,
  }) {
    return _then(_$MomentsListEntityImpl(
      self: freezed == self
          ? _value.self
          : self // ignore: cast_nullable_to_non_nullable
              as String?,
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as String?,
      totalPage: freezed == totalPage
          ? _value.totalPage
          : totalPage // ignore: cast_nullable_to_non_nullable
              as String?,
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ListElement>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MomentsListEntityImpl implements _MomentsListEntity {
  const _$MomentsListEntityImpl(
      {this.self, this.page, this.totalPage, final List<ListElement>? list})
      : _list = list;

  factory _$MomentsListEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$MomentsListEntityImplFromJson(json);

  @override
  final String? self;
  @override
  final String? page;
  @override
  final String? totalPage;
  final List<ListElement>? _list;
  @override
  List<ListElement>? get list {
    final value = _list;
    if (value == null) return null;
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'MomentsListEntity(self: $self, page: $page, totalPage: $totalPage, list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MomentsListEntityImpl &&
            (identical(other.self, self) || other.self == self) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.totalPage, totalPage) ||
                other.totalPage == totalPage) &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, self, page, totalPage,
      const DeepCollectionEquality().hash(_list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MomentsListEntityImplCopyWith<_$MomentsListEntityImpl> get copyWith =>
      __$$MomentsListEntityImplCopyWithImpl<_$MomentsListEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MomentsListEntityImplToJson(
      this,
    );
  }
}

abstract class _MomentsListEntity implements MomentsListEntity {
  const factory _MomentsListEntity(
      {final String? self,
      final String? page,
      final String? totalPage,
      final List<ListElement>? list}) = _$MomentsListEntityImpl;

  factory _MomentsListEntity.fromJson(Map<String, dynamic> json) =
      _$MomentsListEntityImpl.fromJson;

  @override
  String? get self;
  @override
  String? get page;
  @override
  String? get totalPage;
  @override
  List<ListElement>? get list;
  @override
  @JsonKey(ignore: true)
  _$$MomentsListEntityImplCopyWith<_$MomentsListEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ListElement _$ListElementFromJson(Map<String, dynamic> json) {
  return _ListElement.fromJson(json);
}

/// @nodoc
mixin _$ListElement {
  String? get id => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;
  String? get priv => throw _privateConstructorUsedError;
  Content? get content => throw _privateConstructorUsedError;
  @JsonKey(name: 'comment_num')
  String? get commentNum => throw _privateConstructorUsedError;
  @JsonKey(name: 'like_num')
  String? get likeNum => throw _privateConstructorUsedError;
  String? get ip => throw _privateConstructorUsedError;
  String? get sort => throw _privateConstructorUsedError;
  @JsonKey(name: 'dynamic_status')
  String? get dynamicStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_live')
  String? get isLive => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  String? get sex => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_like')
  String? get isLike => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_follow')
  String? get isFollow => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ListElementCopyWith<ListElement> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListElementCopyWith<$Res> {
  factory $ListElementCopyWith(
          ListElement value, $Res Function(ListElement) then) =
      _$ListElementCopyWithImpl<$Res, ListElement>;
  @useResult
  $Res call(
      {String? id,
      String? uid,
      String? priv,
      Content? content,
      @JsonKey(name: 'comment_num') String? commentNum,
      @JsonKey(name: 'like_num') String? likeNum,
      String? ip,
      String? sort,
      @JsonKey(name: 'dynamic_status') String? dynamicStatus,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'updated_at') String? updatedAt,
      @JsonKey(name: 'is_live') String? isLive,
      String? nickname,
      String? avatar,
      String? sex,
      @JsonKey(name: 'is_like') String? isLike,
      @JsonKey(name: 'is_follow') String? isFollow});

  $ContentCopyWith<$Res>? get content;
}

/// @nodoc
class _$ListElementCopyWithImpl<$Res, $Val extends ListElement>
    implements $ListElementCopyWith<$Res> {
  _$ListElementCopyWithImpl(this._value, this._then);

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
    Object? isLive = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? sex = freezed,
    Object? isLike = freezed,
    Object? isFollow = freezed,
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
      isLive: freezed == isLive
          ? _value.isLive
          : isLive // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: freezed == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as String?,
      isLike: freezed == isLike
          ? _value.isLike
          : isLike // ignore: cast_nullable_to_non_nullable
              as String?,
      isFollow: freezed == isFollow
          ? _value.isFollow
          : isFollow // ignore: cast_nullable_to_non_nullable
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
abstract class _$$ListElementImplCopyWith<$Res>
    implements $ListElementCopyWith<$Res> {
  factory _$$ListElementImplCopyWith(
          _$ListElementImpl value, $Res Function(_$ListElementImpl) then) =
      __$$ListElementImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? uid,
      String? priv,
      Content? content,
      @JsonKey(name: 'comment_num') String? commentNum,
      @JsonKey(name: 'like_num') String? likeNum,
      String? ip,
      String? sort,
      @JsonKey(name: 'dynamic_status') String? dynamicStatus,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'updated_at') String? updatedAt,
      @JsonKey(name: 'is_live') String? isLive,
      String? nickname,
      String? avatar,
      String? sex,
      @JsonKey(name: 'is_like') String? isLike,
      @JsonKey(name: 'is_follow') String? isFollow});

  @override
  $ContentCopyWith<$Res>? get content;
}

/// @nodoc
class __$$ListElementImplCopyWithImpl<$Res>
    extends _$ListElementCopyWithImpl<$Res, _$ListElementImpl>
    implements _$$ListElementImplCopyWith<$Res> {
  __$$ListElementImplCopyWithImpl(
      _$ListElementImpl _value, $Res Function(_$ListElementImpl) _then)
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
    Object? isLive = freezed,
    Object? nickname = freezed,
    Object? avatar = freezed,
    Object? sex = freezed,
    Object? isLike = freezed,
    Object? isFollow = freezed,
  }) {
    return _then(_$ListElementImpl(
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
      isLive: freezed == isLive
          ? _value.isLive
          : isLive // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: freezed == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as String?,
      isLike: freezed == isLike
          ? _value.isLike
          : isLike // ignore: cast_nullable_to_non_nullable
              as String?,
      isFollow: freezed == isFollow
          ? _value.isFollow
          : isFollow // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListElementImpl implements _ListElement {
  const _$ListElementImpl(
      {this.id,
      this.uid,
      this.priv,
      this.content,
      @JsonKey(name: 'comment_num') this.commentNum,
      @JsonKey(name: 'like_num') this.likeNum,
      this.ip,
      this.sort,
      @JsonKey(name: 'dynamic_status') this.dynamicStatus,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt,
      @JsonKey(name: 'is_live') this.isLive,
      this.nickname,
      this.avatar,
      this.sex,
      @JsonKey(name: 'is_like') this.isLike,
      @JsonKey(name: 'is_follow') this.isFollow});

  factory _$ListElementImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListElementImplFromJson(json);

  @override
  final String? id;
  @override
  final String? uid;
  @override
  final String? priv;
  @override
  final Content? content;
  @override
  @JsonKey(name: 'comment_num')
  final String? commentNum;
  @override
  @JsonKey(name: 'like_num')
  final String? likeNum;
  @override
  final String? ip;
  @override
  final String? sort;
  @override
  @JsonKey(name: 'dynamic_status')
  final String? dynamicStatus;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @override
  @JsonKey(name: 'is_live')
  final String? isLive;
  @override
  final String? nickname;
  @override
  final String? avatar;
  @override
  final String? sex;
  @override
  @JsonKey(name: 'is_like')
  final String? isLike;
  @override
  @JsonKey(name: 'is_follow')
  final String? isFollow;

  @override
  String toString() {
    return 'ListElement(id: $id, uid: $uid, priv: $priv, content: $content, commentNum: $commentNum, likeNum: $likeNum, ip: $ip, sort: $sort, dynamicStatus: $dynamicStatus, createdAt: $createdAt, updatedAt: $updatedAt, isLive: $isLive, nickname: $nickname, avatar: $avatar, sex: $sex, isLike: $isLike, isFollow: $isFollow)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListElementImpl &&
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
            (identical(other.isLive, isLive) || other.isLive == isLive) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.sex, sex) || other.sex == sex) &&
            (identical(other.isLike, isLike) || other.isLike == isLike) &&
            (identical(other.isFollow, isFollow) ||
                other.isFollow == isFollow));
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
      isLive,
      nickname,
      avatar,
      sex,
      isLike,
      isFollow);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ListElementImplCopyWith<_$ListElementImpl> get copyWith =>
      __$$ListElementImplCopyWithImpl<_$ListElementImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListElementImplToJson(
      this,
    );
  }
}

abstract class _ListElement implements ListElement {
  const factory _ListElement(
      {final String? id,
      final String? uid,
      final String? priv,
      final Content? content,
      @JsonKey(name: 'comment_num') final String? commentNum,
      @JsonKey(name: 'like_num') final String? likeNum,
      final String? ip,
      final String? sort,
      @JsonKey(name: 'dynamic_status') final String? dynamicStatus,
      @JsonKey(name: 'created_at') final String? createdAt,
      @JsonKey(name: 'updated_at') final String? updatedAt,
      @JsonKey(name: 'is_live') final String? isLive,
      final String? nickname,
      final String? avatar,
      final String? sex,
      @JsonKey(name: 'is_like') final String? isLike,
      @JsonKey(name: 'is_follow') final String? isFollow}) = _$ListElementImpl;

  factory _ListElement.fromJson(Map<String, dynamic> json) =
      _$ListElementImpl.fromJson;

  @override
  String? get id;
  @override
  String? get uid;
  @override
  String? get priv;
  @override
  Content? get content;
  @override
  @JsonKey(name: 'comment_num')
  String? get commentNum;
  @override
  @JsonKey(name: 'like_num')
  String? get likeNum;
  @override
  String? get ip;
  @override
  String? get sort;
  @override
  @JsonKey(name: 'dynamic_status')
  String? get dynamicStatus;
  @override
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  String? get updatedAt;
  @override
  @JsonKey(name: 'is_live')
  String? get isLive;
  @override
  String? get nickname;
  @override
  String? get avatar;
  @override
  String? get sex;
  @override
  @JsonKey(name: 'is_like')
  String? get isLike;
  @override
  @JsonKey(name: 'is_follow')
  String? get isFollow;
  @override
  @JsonKey(ignore: true)
  _$$ListElementImplCopyWith<_$ListElementImpl> get copyWith =>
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
