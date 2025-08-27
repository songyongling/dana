// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_search_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserSearchEntity _$UserSearchEntityFromJson(Map<String, dynamic> json) {
  return _UserSearchEntity.fromJson(json);
}

/// @nodoc
mixin _$UserSearchEntity {
  List<RoomListElement>? get roomList => throw _privateConstructorUsedError;
  List<RoomListElement>? get userList => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;
  int? get totalPage => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserSearchEntityCopyWith<UserSearchEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserSearchEntityCopyWith<$Res> {
  factory $UserSearchEntityCopyWith(
          UserSearchEntity value, $Res Function(UserSearchEntity) then) =
      _$UserSearchEntityCopyWithImpl<$Res, UserSearchEntity>;
  @useResult
  $Res call(
      {List<RoomListElement>? roomList,
      List<RoomListElement>? userList,
      int? page,
      int? totalPage});
}

/// @nodoc
class _$UserSearchEntityCopyWithImpl<$Res, $Val extends UserSearchEntity>
    implements $UserSearchEntityCopyWith<$Res> {
  _$UserSearchEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? roomList = freezed,
    Object? userList = freezed,
    Object? page = freezed,
    Object? totalPage = freezed,
  }) {
    return _then(_value.copyWith(
      roomList: freezed == roomList
          ? _value.roomList
          : roomList // ignore: cast_nullable_to_non_nullable
              as List<RoomListElement>?,
      userList: freezed == userList
          ? _value.userList
          : userList // ignore: cast_nullable_to_non_nullable
              as List<RoomListElement>?,
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPage: freezed == totalPage
          ? _value.totalPage
          : totalPage // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserSearchEntityImplCopyWith<$Res>
    implements $UserSearchEntityCopyWith<$Res> {
  factory _$$UserSearchEntityImplCopyWith(_$UserSearchEntityImpl value,
          $Res Function(_$UserSearchEntityImpl) then) =
      __$$UserSearchEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<RoomListElement>? roomList,
      List<RoomListElement>? userList,
      int? page,
      int? totalPage});
}

/// @nodoc
class __$$UserSearchEntityImplCopyWithImpl<$Res>
    extends _$UserSearchEntityCopyWithImpl<$Res, _$UserSearchEntityImpl>
    implements _$$UserSearchEntityImplCopyWith<$Res> {
  __$$UserSearchEntityImplCopyWithImpl(_$UserSearchEntityImpl _value,
      $Res Function(_$UserSearchEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? roomList = freezed,
    Object? userList = freezed,
    Object? page = freezed,
    Object? totalPage = freezed,
  }) {
    return _then(_$UserSearchEntityImpl(
      roomList: freezed == roomList
          ? _value._roomList
          : roomList // ignore: cast_nullable_to_non_nullable
              as List<RoomListElement>?,
      userList: freezed == userList
          ? _value._userList
          : userList // ignore: cast_nullable_to_non_nullable
              as List<RoomListElement>?,
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPage: freezed == totalPage
          ? _value.totalPage
          : totalPage // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserSearchEntityImpl implements _UserSearchEntity {
  const _$UserSearchEntityImpl(
      {final List<RoomListElement>? roomList,
      final List<RoomListElement>? userList,
      this.page,
      this.totalPage})
      : _roomList = roomList,
        _userList = userList;

  factory _$UserSearchEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSearchEntityImplFromJson(json);

  final List<RoomListElement>? _roomList;
  @override
  List<RoomListElement>? get roomList {
    final value = _roomList;
    if (value == null) return null;
    if (_roomList is EqualUnmodifiableListView) return _roomList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<RoomListElement>? _userList;
  @override
  List<RoomListElement>? get userList {
    final value = _userList;
    if (value == null) return null;
    if (_userList is EqualUnmodifiableListView) return _userList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final int? page;
  @override
  final int? totalPage;

  @override
  String toString() {
    return 'UserSearchEntity(roomList: $roomList, userList: $userList, page: $page, totalPage: $totalPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSearchEntityImpl &&
            const DeepCollectionEquality().equals(other._roomList, _roomList) &&
            const DeepCollectionEquality().equals(other._userList, _userList) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.totalPage, totalPage) ||
                other.totalPage == totalPage));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_roomList),
      const DeepCollectionEquality().hash(_userList),
      page,
      totalPage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserSearchEntityImplCopyWith<_$UserSearchEntityImpl> get copyWith =>
      __$$UserSearchEntityImplCopyWithImpl<_$UserSearchEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserSearchEntityImplToJson(
      this,
    );
  }
}

abstract class _UserSearchEntity implements UserSearchEntity {
  const factory _UserSearchEntity(
      {final List<RoomListElement>? roomList,
      final List<RoomListElement>? userList,
      final int? page,
      final int? totalPage}) = _$UserSearchEntityImpl;

  factory _UserSearchEntity.fromJson(Map<String, dynamic> json) =
      _$UserSearchEntityImpl.fromJson;

  @override
  List<RoomListElement>? get roomList;
  @override
  List<RoomListElement>? get userList;
  @override
  int? get page;
  @override
  int? get totalPage;
  @override
  @JsonKey(ignore: true)
  _$$UserSearchEntityImplCopyWith<_$UserSearchEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RoomListElement _$RoomListElementFromJson(Map<String, dynamic> json) {
  return _RoomListElement.fromJson(json);
}

/// @nodoc
mixin _$RoomListElement {
  int? get id => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  String? get danaId => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  int? get sex => throw _privateConstructorUsedError;
  String? get birthday => throw _privateConstructorUsedError;
  int? get status => throw _privateConstructorUsedError;
  String? get origin => throw _privateConstructorUsedError;
  String? get desc => throw _privateConstructorUsedError;
  int? get createdAt => throw _privateConstructorUsedError;
  int? get updatedAt => throw _privateConstructorUsedError;
  String? get rid => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  int? get coinall => throw _privateConstructorUsedError;
  String? get coinrank => throw _privateConstructorUsedError;
  int? get level => throw _privateConstructorUsedError;
  int? get beautyUid => throw _privateConstructorUsedError;
  int? get score => throw _privateConstructorUsedError;
  int? get nobleLevel => throw _privateConstructorUsedError;
  String? get headImgNormal => throw _privateConstructorUsedError;
  String? get headImg => throw _privateConstructorUsedError;
  int? get coin => throw _privateConstructorUsedError;
  double? get diamond => throw _privateConstructorUsedError;
  int? get nextLevelNum => throw _privateConstructorUsedError;
  int? get avatarFrameDressConfigId => throw _privateConstructorUsedError;
  int? get bubbleDressConfigId => throw _privateConstructorUsedError;
  int? get thisLevelNum => throw _privateConstructorUsedError;
  int? get rankLevel => throw _privateConstructorUsedError;
  String? get avatarFrame => throw _privateConstructorUsedError;
  String? get titleFrame => throw _privateConstructorUsedError;
  int? get userType => throw _privateConstructorUsedError;
  Tags? get tags => throw _privateConstructorUsedError;
  int? get fansNum => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomListElementCopyWith<RoomListElement> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomListElementCopyWith<$Res> {
  factory $RoomListElementCopyWith(
          RoomListElement value, $Res Function(RoomListElement) then) =
      _$RoomListElementCopyWithImpl<$Res, RoomListElement>;
  @useResult
  $Res call(
      {int? id,
      String? userId,
      String? danaId,
      String? username,
      String? nickname,
      String? email,
      String? avatar,
      int? sex,
      String? birthday,
      int? status,
      String? origin,
      String? desc,
      int? createdAt,
      int? updatedAt,
      String? rid,
      String? uid,
      String? title,
      int? coinall,
      String? coinrank,
      int? level,
      int? beautyUid,
      int? score,
      int? nobleLevel,
      String? headImgNormal,
      String? headImg,
      int? coin,
      double? diamond,
      int? nextLevelNum,
      int? avatarFrameDressConfigId,
      int? bubbleDressConfigId,
      int? thisLevelNum,
      int? rankLevel,
      String? avatarFrame,
      String? titleFrame,
      int? userType,
      Tags? tags,
      int? fansNum});

  $TagsCopyWith<$Res>? get tags;
}

/// @nodoc
class _$RoomListElementCopyWithImpl<$Res, $Val extends RoomListElement>
    implements $RoomListElementCopyWith<$Res> {
  _$RoomListElementCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = freezed,
    Object? danaId = freezed,
    Object? username = freezed,
    Object? nickname = freezed,
    Object? email = freezed,
    Object? avatar = freezed,
    Object? sex = freezed,
    Object? birthday = freezed,
    Object? status = freezed,
    Object? origin = freezed,
    Object? desc = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? rid = freezed,
    Object? uid = freezed,
    Object? title = freezed,
    Object? coinall = freezed,
    Object? coinrank = freezed,
    Object? level = freezed,
    Object? beautyUid = freezed,
    Object? score = freezed,
    Object? nobleLevel = freezed,
    Object? headImgNormal = freezed,
    Object? headImg = freezed,
    Object? coin = freezed,
    Object? diamond = freezed,
    Object? nextLevelNum = freezed,
    Object? avatarFrameDressConfigId = freezed,
    Object? bubbleDressConfigId = freezed,
    Object? thisLevelNum = freezed,
    Object? rankLevel = freezed,
    Object? avatarFrame = freezed,
    Object? titleFrame = freezed,
    Object? userType = freezed,
    Object? tags = freezed,
    Object? fansNum = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      danaId: freezed == danaId
          ? _value.danaId
          : danaId // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: freezed == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as int?,
      birthday: freezed == birthday
          ? _value.birthday
          : birthday // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      origin: freezed == origin
          ? _value.origin
          : origin // ignore: cast_nullable_to_non_nullable
              as String?,
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as int?,
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      coinall: freezed == coinall
          ? _value.coinall
          : coinall // ignore: cast_nullable_to_non_nullable
              as int?,
      coinrank: freezed == coinrank
          ? _value.coinrank
          : coinrank // ignore: cast_nullable_to_non_nullable
              as String?,
      level: freezed == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as int?,
      beautyUid: freezed == beautyUid
          ? _value.beautyUid
          : beautyUid // ignore: cast_nullable_to_non_nullable
              as int?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int?,
      nobleLevel: freezed == nobleLevel
          ? _value.nobleLevel
          : nobleLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      headImgNormal: freezed == headImgNormal
          ? _value.headImgNormal
          : headImgNormal // ignore: cast_nullable_to_non_nullable
              as String?,
      headImg: freezed == headImg
          ? _value.headImg
          : headImg // ignore: cast_nullable_to_non_nullable
              as String?,
      coin: freezed == coin
          ? _value.coin
          : coin // ignore: cast_nullable_to_non_nullable
              as int?,
      diamond: freezed == diamond
          ? _value.diamond
          : diamond // ignore: cast_nullable_to_non_nullable
              as double?,
      nextLevelNum: freezed == nextLevelNum
          ? _value.nextLevelNum
          : nextLevelNum // ignore: cast_nullable_to_non_nullable
              as int?,
      avatarFrameDressConfigId: freezed == avatarFrameDressConfigId
          ? _value.avatarFrameDressConfigId
          : avatarFrameDressConfigId // ignore: cast_nullable_to_non_nullable
              as int?,
      bubbleDressConfigId: freezed == bubbleDressConfigId
          ? _value.bubbleDressConfigId
          : bubbleDressConfigId // ignore: cast_nullable_to_non_nullable
              as int?,
      thisLevelNum: freezed == thisLevelNum
          ? _value.thisLevelNum
          : thisLevelNum // ignore: cast_nullable_to_non_nullable
              as int?,
      rankLevel: freezed == rankLevel
          ? _value.rankLevel
          : rankLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      avatarFrame: freezed == avatarFrame
          ? _value.avatarFrame
          : avatarFrame // ignore: cast_nullable_to_non_nullable
              as String?,
      titleFrame: freezed == titleFrame
          ? _value.titleFrame
          : titleFrame // ignore: cast_nullable_to_non_nullable
              as String?,
      userType: freezed == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as int?,
      tags: freezed == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as Tags?,
      fansNum: freezed == fansNum
          ? _value.fansNum
          : fansNum // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $TagsCopyWith<$Res>? get tags {
    if (_value.tags == null) {
      return null;
    }

    return $TagsCopyWith<$Res>(_value.tags!, (value) {
      return _then(_value.copyWith(tags: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RoomListElementImplCopyWith<$Res>
    implements $RoomListElementCopyWith<$Res> {
  factory _$$RoomListElementImplCopyWith(_$RoomListElementImpl value,
          $Res Function(_$RoomListElementImpl) then) =
      __$$RoomListElementImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? id,
      String? userId,
      String? danaId,
      String? username,
      String? nickname,
      String? email,
      String? avatar,
      int? sex,
      String? birthday,
      int? status,
      String? origin,
      String? desc,
      int? createdAt,
      int? updatedAt,
      String? rid,
      String? uid,
      String? title,
      int? coinall,
      String? coinrank,
      int? level,
      int? beautyUid,
      int? score,
      int? nobleLevel,
      String? headImgNormal,
      String? headImg,
      int? coin,
      double? diamond,
      int? nextLevelNum,
      int? avatarFrameDressConfigId,
      int? bubbleDressConfigId,
      int? thisLevelNum,
      int? rankLevel,
      String? avatarFrame,
      String? titleFrame,
      int? userType,
      Tags? tags,
      int? fansNum});

  @override
  $TagsCopyWith<$Res>? get tags;
}

/// @nodoc
class __$$RoomListElementImplCopyWithImpl<$Res>
    extends _$RoomListElementCopyWithImpl<$Res, _$RoomListElementImpl>
    implements _$$RoomListElementImplCopyWith<$Res> {
  __$$RoomListElementImplCopyWithImpl(
      _$RoomListElementImpl _value, $Res Function(_$RoomListElementImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = freezed,
    Object? danaId = freezed,
    Object? username = freezed,
    Object? nickname = freezed,
    Object? email = freezed,
    Object? avatar = freezed,
    Object? sex = freezed,
    Object? birthday = freezed,
    Object? status = freezed,
    Object? origin = freezed,
    Object? desc = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? rid = freezed,
    Object? uid = freezed,
    Object? title = freezed,
    Object? coinall = freezed,
    Object? coinrank = freezed,
    Object? level = freezed,
    Object? beautyUid = freezed,
    Object? score = freezed,
    Object? nobleLevel = freezed,
    Object? headImgNormal = freezed,
    Object? headImg = freezed,
    Object? coin = freezed,
    Object? diamond = freezed,
    Object? nextLevelNum = freezed,
    Object? avatarFrameDressConfigId = freezed,
    Object? bubbleDressConfigId = freezed,
    Object? thisLevelNum = freezed,
    Object? rankLevel = freezed,
    Object? avatarFrame = freezed,
    Object? titleFrame = freezed,
    Object? userType = freezed,
    Object? tags = freezed,
    Object? fansNum = freezed,
  }) {
    return _then(_$RoomListElementImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      danaId: freezed == danaId
          ? _value.danaId
          : danaId // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: freezed == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as int?,
      birthday: freezed == birthday
          ? _value.birthday
          : birthday // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      origin: freezed == origin
          ? _value.origin
          : origin // ignore: cast_nullable_to_non_nullable
              as String?,
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as int?,
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      coinall: freezed == coinall
          ? _value.coinall
          : coinall // ignore: cast_nullable_to_non_nullable
              as int?,
      coinrank: freezed == coinrank
          ? _value.coinrank
          : coinrank // ignore: cast_nullable_to_non_nullable
              as String?,
      level: freezed == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as int?,
      beautyUid: freezed == beautyUid
          ? _value.beautyUid
          : beautyUid // ignore: cast_nullable_to_non_nullable
              as int?,
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int?,
      nobleLevel: freezed == nobleLevel
          ? _value.nobleLevel
          : nobleLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      headImgNormal: freezed == headImgNormal
          ? _value.headImgNormal
          : headImgNormal // ignore: cast_nullable_to_non_nullable
              as String?,
      headImg: freezed == headImg
          ? _value.headImg
          : headImg // ignore: cast_nullable_to_non_nullable
              as String?,
      coin: freezed == coin
          ? _value.coin
          : coin // ignore: cast_nullable_to_non_nullable
              as int?,
      diamond: freezed == diamond
          ? _value.diamond
          : diamond // ignore: cast_nullable_to_non_nullable
              as double?,
      nextLevelNum: freezed == nextLevelNum
          ? _value.nextLevelNum
          : nextLevelNum // ignore: cast_nullable_to_non_nullable
              as int?,
      avatarFrameDressConfigId: freezed == avatarFrameDressConfigId
          ? _value.avatarFrameDressConfigId
          : avatarFrameDressConfigId // ignore: cast_nullable_to_non_nullable
              as int?,
      bubbleDressConfigId: freezed == bubbleDressConfigId
          ? _value.bubbleDressConfigId
          : bubbleDressConfigId // ignore: cast_nullable_to_non_nullable
              as int?,
      thisLevelNum: freezed == thisLevelNum
          ? _value.thisLevelNum
          : thisLevelNum // ignore: cast_nullable_to_non_nullable
              as int?,
      rankLevel: freezed == rankLevel
          ? _value.rankLevel
          : rankLevel // ignore: cast_nullable_to_non_nullable
              as int?,
      avatarFrame: freezed == avatarFrame
          ? _value.avatarFrame
          : avatarFrame // ignore: cast_nullable_to_non_nullable
              as String?,
      titleFrame: freezed == titleFrame
          ? _value.titleFrame
          : titleFrame // ignore: cast_nullable_to_non_nullable
              as String?,
      userType: freezed == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as int?,
      tags: freezed == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as Tags?,
      fansNum: freezed == fansNum
          ? _value.fansNum
          : fansNum // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomListElementImpl implements _RoomListElement {
  const _$RoomListElementImpl(
      {this.id,
      this.userId,
      this.danaId,
      this.username,
      this.nickname,
      this.email,
      this.avatar,
      this.sex,
      this.birthday,
      this.status,
      this.origin,
      this.desc,
      this.createdAt,
      this.updatedAt,
      this.rid,
      this.uid,
      this.title,
      this.coinall,
      this.coinrank,
      this.level,
      this.beautyUid,
      this.score,
      this.nobleLevel,
      this.headImgNormal,
      this.headImg,
      this.coin,
      this.diamond,
      this.nextLevelNum,
      this.avatarFrameDressConfigId,
      this.bubbleDressConfigId,
      this.thisLevelNum,
      this.rankLevel,
      this.avatarFrame,
      this.titleFrame,
      this.userType,
      this.tags,
      this.fansNum});

  factory _$RoomListElementImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomListElementImplFromJson(json);

  @override
  final int? id;
  @override
  final String? userId;
  @override
  final String? danaId;
  @override
  final String? username;
  @override
  final String? nickname;
  @override
  final String? email;
  @override
  final String? avatar;
  @override
  final int? sex;
  @override
  final String? birthday;
  @override
  final int? status;
  @override
  final String? origin;
  @override
  final String? desc;
  @override
  final int? createdAt;
  @override
  final int? updatedAt;
  @override
  final String? rid;
  @override
  final String? uid;
  @override
  final String? title;
  @override
  final int? coinall;
  @override
  final String? coinrank;
  @override
  final int? level;
  @override
  final int? beautyUid;
  @override
  final int? score;
  @override
  final int? nobleLevel;
  @override
  final String? headImgNormal;
  @override
  final String? headImg;
  @override
  final int? coin;
  @override
  final double? diamond;
  @override
  final int? nextLevelNum;
  @override
  final int? avatarFrameDressConfigId;
  @override
  final int? bubbleDressConfigId;
  @override
  final int? thisLevelNum;
  @override
  final int? rankLevel;
  @override
  final String? avatarFrame;
  @override
  final String? titleFrame;
  @override
  final int? userType;
  @override
  final Tags? tags;
  @override
  final int? fansNum;

  @override
  String toString() {
    return 'RoomListElement(id: $id, userId: $userId, danaId: $danaId, username: $username, nickname: $nickname, email: $email, avatar: $avatar, sex: $sex, birthday: $birthday, status: $status, origin: $origin, desc: $desc, createdAt: $createdAt, updatedAt: $updatedAt, rid: $rid, uid: $uid, title: $title, coinall: $coinall, coinrank: $coinrank, level: $level, beautyUid: $beautyUid, score: $score, nobleLevel: $nobleLevel, headImgNormal: $headImgNormal, headImg: $headImg, coin: $coin, diamond: $diamond, nextLevelNum: $nextLevelNum, avatarFrameDressConfigId: $avatarFrameDressConfigId, bubbleDressConfigId: $bubbleDressConfigId, thisLevelNum: $thisLevelNum, rankLevel: $rankLevel, avatarFrame: $avatarFrame, titleFrame: $titleFrame, userType: $userType, tags: $tags, fansNum: $fansNum)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomListElementImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.danaId, danaId) || other.danaId == danaId) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.sex, sex) || other.sex == sex) &&
            (identical(other.birthday, birthday) ||
                other.birthday == birthday) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.origin, origin) || other.origin == origin) &&
            (identical(other.desc, desc) || other.desc == desc) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.rid, rid) || other.rid == rid) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.coinall, coinall) || other.coinall == coinall) &&
            (identical(other.coinrank, coinrank) ||
                other.coinrank == coinrank) &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.beautyUid, beautyUid) ||
                other.beautyUid == beautyUid) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.nobleLevel, nobleLevel) ||
                other.nobleLevel == nobleLevel) &&
            (identical(other.headImgNormal, headImgNormal) ||
                other.headImgNormal == headImgNormal) &&
            (identical(other.headImg, headImg) || other.headImg == headImg) &&
            (identical(other.coin, coin) || other.coin == coin) &&
            (identical(other.diamond, diamond) || other.diamond == diamond) &&
            (identical(other.nextLevelNum, nextLevelNum) ||
                other.nextLevelNum == nextLevelNum) &&
            (identical(
                    other.avatarFrameDressConfigId, avatarFrameDressConfigId) ||
                other.avatarFrameDressConfigId == avatarFrameDressConfigId) &&
            (identical(other.bubbleDressConfigId, bubbleDressConfigId) ||
                other.bubbleDressConfigId == bubbleDressConfigId) &&
            (identical(other.thisLevelNum, thisLevelNum) ||
                other.thisLevelNum == thisLevelNum) &&
            (identical(other.rankLevel, rankLevel) ||
                other.rankLevel == rankLevel) &&
            (identical(other.avatarFrame, avatarFrame) ||
                other.avatarFrame == avatarFrame) &&
            (identical(other.titleFrame, titleFrame) ||
                other.titleFrame == titleFrame) &&
            (identical(other.userType, userType) ||
                other.userType == userType) &&
            (identical(other.tags, tags) || other.tags == tags) &&
            (identical(other.fansNum, fansNum) || other.fansNum == fansNum));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        userId,
        danaId,
        username,
        nickname,
        email,
        avatar,
        sex,
        birthday,
        status,
        origin,
        desc,
        createdAt,
        updatedAt,
        rid,
        uid,
        title,
        coinall,
        coinrank,
        level,
        beautyUid,
        score,
        nobleLevel,
        headImgNormal,
        headImg,
        coin,
        diamond,
        nextLevelNum,
        avatarFrameDressConfigId,
        bubbleDressConfigId,
        thisLevelNum,
        rankLevel,
        avatarFrame,
        titleFrame,
        userType,
        tags,
        fansNum
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomListElementImplCopyWith<_$RoomListElementImpl> get copyWith =>
      __$$RoomListElementImplCopyWithImpl<_$RoomListElementImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomListElementImplToJson(
      this,
    );
  }
}

abstract class _RoomListElement implements RoomListElement {
  const factory _RoomListElement(
      {final int? id,
      final String? userId,
      final String? danaId,
      final String? username,
      final String? nickname,
      final String? email,
      final String? avatar,
      final int? sex,
      final String? birthday,
      final int? status,
      final String? origin,
      final String? desc,
      final int? createdAt,
      final int? updatedAt,
      final String? rid,
      final String? uid,
      final String? title,
      final int? coinall,
      final String? coinrank,
      final int? level,
      final int? beautyUid,
      final int? score,
      final int? nobleLevel,
      final String? headImgNormal,
      final String? headImg,
      final int? coin,
      final double? diamond,
      final int? nextLevelNum,
      final int? avatarFrameDressConfigId,
      final int? bubbleDressConfigId,
      final int? thisLevelNum,
      final int? rankLevel,
      final String? avatarFrame,
      final String? titleFrame,
      final int? userType,
      final Tags? tags,
      final int? fansNum}) = _$RoomListElementImpl;

  factory _RoomListElement.fromJson(Map<String, dynamic> json) =
      _$RoomListElementImpl.fromJson;

  @override
  int? get id;
  @override
  String? get userId;
  @override
  String? get danaId;
  @override
  String? get username;
  @override
  String? get nickname;
  @override
  String? get email;
  @override
  String? get avatar;
  @override
  int? get sex;
  @override
  String? get birthday;
  @override
  int? get status;
  @override
  String? get origin;
  @override
  String? get desc;
  @override
  int? get createdAt;
  @override
  int? get updatedAt;
  @override
  String? get rid;
  @override
  String? get uid;
  @override
  String? get title;
  @override
  int? get coinall;
  @override
  String? get coinrank;
  @override
  int? get level;
  @override
  int? get beautyUid;
  @override
  int? get score;
  @override
  int? get nobleLevel;
  @override
  String? get headImgNormal;
  @override
  String? get headImg;
  @override
  int? get coin;
  @override
  double? get diamond;
  @override
  int? get nextLevelNum;
  @override
  int? get avatarFrameDressConfigId;
  @override
  int? get bubbleDressConfigId;
  @override
  int? get thisLevelNum;
  @override
  int? get rankLevel;
  @override
  String? get avatarFrame;
  @override
  String? get titleFrame;
  @override
  int? get userType;
  @override
  Tags? get tags;
  @override
  int? get fansNum;
  @override
  @JsonKey(ignore: true)
  _$$RoomListElementImplCopyWith<_$RoomListElementImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Tags _$TagsFromJson(Map<String, dynamic> json) {
  return _Tags.fromJson(json);
}

/// @nodoc
mixin _$Tags {
  String? get name => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  String? get nameIcon => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TagsCopyWith<Tags> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TagsCopyWith<$Res> {
  factory $TagsCopyWith(Tags value, $Res Function(Tags) then) =
      _$TagsCopyWithImpl<$Res, Tags>;
  @useResult
  $Res call({String? name, String? color, String? nameIcon});
}

/// @nodoc
class _$TagsCopyWithImpl<$Res, $Val extends Tags>
    implements $TagsCopyWith<$Res> {
  _$TagsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? color = freezed,
    Object? nameIcon = freezed,
  }) {
    return _then(_value.copyWith(
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      nameIcon: freezed == nameIcon
          ? _value.nameIcon
          : nameIcon // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TagsImplCopyWith<$Res> implements $TagsCopyWith<$Res> {
  factory _$$TagsImplCopyWith(
          _$TagsImpl value, $Res Function(_$TagsImpl) then) =
      __$$TagsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? name, String? color, String? nameIcon});
}

/// @nodoc
class __$$TagsImplCopyWithImpl<$Res>
    extends _$TagsCopyWithImpl<$Res, _$TagsImpl>
    implements _$$TagsImplCopyWith<$Res> {
  __$$TagsImplCopyWithImpl(_$TagsImpl _value, $Res Function(_$TagsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? color = freezed,
    Object? nameIcon = freezed,
  }) {
    return _then(_$TagsImpl(
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      nameIcon: freezed == nameIcon
          ? _value.nameIcon
          : nameIcon // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TagsImpl implements _Tags {
  const _$TagsImpl({this.name, this.color, this.nameIcon});

  factory _$TagsImpl.fromJson(Map<String, dynamic> json) =>
      _$$TagsImplFromJson(json);

  @override
  final String? name;
  @override
  final String? color;
  @override
  final String? nameIcon;

  @override
  String toString() {
    return 'Tags(name: $name, color: $color, nameIcon: $nameIcon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TagsImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.nameIcon, nameIcon) ||
                other.nameIcon == nameIcon));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name, color, nameIcon);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TagsImplCopyWith<_$TagsImpl> get copyWith =>
      __$$TagsImplCopyWithImpl<_$TagsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TagsImplToJson(
      this,
    );
  }
}

abstract class _Tags implements Tags {
  const factory _Tags(
      {final String? name,
      final String? color,
      final String? nameIcon}) = _$TagsImpl;

  factory _Tags.fromJson(Map<String, dynamic> json) = _$TagsImpl.fromJson;

  @override
  String? get name;
  @override
  String? get color;
  @override
  String? get nameIcon;
  @override
  @JsonKey(ignore: true)
  _$$TagsImplCopyWith<_$TagsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
