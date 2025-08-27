// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contract_list_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ContractListEntity _$ContractListEntityFromJson(Map<String, dynamic> json) {
  return _ContractListEntity.fromJson(json);
}

/// @nodoc
mixin _$ContractListEntity {
  @JsonKey(name: 'opposite_lists')
  List<OppositeList>? get oppositeLists => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_info')
  UserInfo? get userInfo => throw _privateConstructorUsedError;
  @JsonKey(name: 'unbind_coin')
  String? get unbindCoin => throw _privateConstructorUsedError;
  @JsonKey(name: 'max_seat')
  String? get maxSeat => throw _privateConstructorUsedError;
  @JsonKey(name: 'bind_num')
  String? get bindNum => throw _privateConstructorUsedError;
  @JsonKey(name: 'relationship_desc')
  String? get relationshipDesc => throw _privateConstructorUsedError;
  @JsonKey(name: 'lock_num')
  String? get lockNum => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ContractListEntityCopyWith<ContractListEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContractListEntityCopyWith<$Res> {
  factory $ContractListEntityCopyWith(
          ContractListEntity value, $Res Function(ContractListEntity) then) =
      _$ContractListEntityCopyWithImpl<$Res, ContractListEntity>;
  @useResult
  $Res call(
      {@JsonKey(name: 'opposite_lists') List<OppositeList>? oppositeLists,
      @JsonKey(name: 'user_info') UserInfo? userInfo,
      @JsonKey(name: 'unbind_coin') String? unbindCoin,
      @JsonKey(name: 'max_seat') String? maxSeat,
      @JsonKey(name: 'bind_num') String? bindNum,
      @JsonKey(name: 'relationship_desc') String? relationshipDesc,
      @JsonKey(name: 'lock_num') String? lockNum});

  $UserInfoCopyWith<$Res>? get userInfo;
}

/// @nodoc
class _$ContractListEntityCopyWithImpl<$Res, $Val extends ContractListEntity>
    implements $ContractListEntityCopyWith<$Res> {
  _$ContractListEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? oppositeLists = freezed,
    Object? userInfo = freezed,
    Object? unbindCoin = freezed,
    Object? maxSeat = freezed,
    Object? bindNum = freezed,
    Object? relationshipDesc = freezed,
    Object? lockNum = freezed,
  }) {
    return _then(_value.copyWith(
      oppositeLists: freezed == oppositeLists
          ? _value.oppositeLists
          : oppositeLists // ignore: cast_nullable_to_non_nullable
              as List<OppositeList>?,
      userInfo: freezed == userInfo
          ? _value.userInfo
          : userInfo // ignore: cast_nullable_to_non_nullable
              as UserInfo?,
      unbindCoin: freezed == unbindCoin
          ? _value.unbindCoin
          : unbindCoin // ignore: cast_nullable_to_non_nullable
              as String?,
      maxSeat: freezed == maxSeat
          ? _value.maxSeat
          : maxSeat // ignore: cast_nullable_to_non_nullable
              as String?,
      bindNum: freezed == bindNum
          ? _value.bindNum
          : bindNum // ignore: cast_nullable_to_non_nullable
              as String?,
      relationshipDesc: freezed == relationshipDesc
          ? _value.relationshipDesc
          : relationshipDesc // ignore: cast_nullable_to_non_nullable
              as String?,
      lockNum: freezed == lockNum
          ? _value.lockNum
          : lockNum // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserInfoCopyWith<$Res>? get userInfo {
    if (_value.userInfo == null) {
      return null;
    }

    return $UserInfoCopyWith<$Res>(_value.userInfo!, (value) {
      return _then(_value.copyWith(userInfo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ContractListEntityImplCopyWith<$Res>
    implements $ContractListEntityCopyWith<$Res> {
  factory _$$ContractListEntityImplCopyWith(_$ContractListEntityImpl value,
          $Res Function(_$ContractListEntityImpl) then) =
      __$$ContractListEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'opposite_lists') List<OppositeList>? oppositeLists,
      @JsonKey(name: 'user_info') UserInfo? userInfo,
      @JsonKey(name: 'unbind_coin') String? unbindCoin,
      @JsonKey(name: 'max_seat') String? maxSeat,
      @JsonKey(name: 'bind_num') String? bindNum,
      @JsonKey(name: 'relationship_desc') String? relationshipDesc,
      @JsonKey(name: 'lock_num') String? lockNum});

  @override
  $UserInfoCopyWith<$Res>? get userInfo;
}

/// @nodoc
class __$$ContractListEntityImplCopyWithImpl<$Res>
    extends _$ContractListEntityCopyWithImpl<$Res, _$ContractListEntityImpl>
    implements _$$ContractListEntityImplCopyWith<$Res> {
  __$$ContractListEntityImplCopyWithImpl(_$ContractListEntityImpl _value,
      $Res Function(_$ContractListEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? oppositeLists = freezed,
    Object? userInfo = freezed,
    Object? unbindCoin = freezed,
    Object? maxSeat = freezed,
    Object? bindNum = freezed,
    Object? relationshipDesc = freezed,
    Object? lockNum = freezed,
  }) {
    return _then(_$ContractListEntityImpl(
      oppositeLists: freezed == oppositeLists
          ? _value.oppositeLists
          : oppositeLists // ignore: cast_nullable_to_non_nullable
              as List<OppositeList>?,
      userInfo: freezed == userInfo
          ? _value.userInfo
          : userInfo // ignore: cast_nullable_to_non_nullable
              as UserInfo?,
      unbindCoin: freezed == unbindCoin
          ? _value.unbindCoin
          : unbindCoin // ignore: cast_nullable_to_non_nullable
              as String?,
      maxSeat: freezed == maxSeat
          ? _value.maxSeat
          : maxSeat // ignore: cast_nullable_to_non_nullable
              as String?,
      bindNum: freezed == bindNum
          ? _value.bindNum
          : bindNum // ignore: cast_nullable_to_non_nullable
              as String?,
      relationshipDesc: freezed == relationshipDesc
          ? _value.relationshipDesc
          : relationshipDesc // ignore: cast_nullable_to_non_nullable
              as String?,
      lockNum: freezed == lockNum
          ? _value.lockNum
          : lockNum // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ContractListEntityImpl implements _ContractListEntity {
  const _$ContractListEntityImpl(
      {@JsonKey(name: 'opposite_lists') this.oppositeLists,
      @JsonKey(name: 'user_info') this.userInfo,
      @JsonKey(name: 'unbind_coin') this.unbindCoin,
      @JsonKey(name: 'max_seat') this.maxSeat,
      @JsonKey(name: 'bind_num') this.bindNum,
      @JsonKey(name: 'relationship_desc') this.relationshipDesc,
      @JsonKey(name: 'lock_num') this.lockNum});

  factory _$ContractListEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$ContractListEntityImplFromJson(json);

  @override
  @JsonKey(name: 'opposite_lists')
  final List<OppositeList>? oppositeLists;
  @override
  @JsonKey(name: 'user_info')
  final UserInfo? userInfo;
  @override
  @JsonKey(name: 'unbind_coin')
  final String? unbindCoin;
  @override
  @JsonKey(name: 'max_seat')
  final String? maxSeat;
  @override
  @JsonKey(name: 'bind_num')
  final String? bindNum;
  @override
  @JsonKey(name: 'relationship_desc')
  final String? relationshipDesc;
  @override
  @JsonKey(name: 'lock_num')
  final String? lockNum;

  @override
  String toString() {
    return 'ContractListEntity(oppositeLists: $oppositeLists, userInfo: $userInfo, unbindCoin: $unbindCoin, maxSeat: $maxSeat, bindNum: $bindNum, relationshipDesc: $relationshipDesc, lockNum: $lockNum)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContractListEntityImpl &&
            const DeepCollectionEquality()
                .equals(other.oppositeLists, oppositeLists) &&
            (identical(other.userInfo, userInfo) ||
                other.userInfo == userInfo) &&
            (identical(other.unbindCoin, unbindCoin) ||
                other.unbindCoin == unbindCoin) &&
            (identical(other.maxSeat, maxSeat) || other.maxSeat == maxSeat) &&
            (identical(other.bindNum, bindNum) || other.bindNum == bindNum) &&
            (identical(other.relationshipDesc, relationshipDesc) ||
                other.relationshipDesc == relationshipDesc) &&
            (identical(other.lockNum, lockNum) || other.lockNum == lockNum));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(oppositeLists),
      userInfo,
      unbindCoin,
      maxSeat,
      bindNum,
      relationshipDesc,
      lockNum);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContractListEntityImplCopyWith<_$ContractListEntityImpl> get copyWith =>
      __$$ContractListEntityImplCopyWithImpl<_$ContractListEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ContractListEntityImplToJson(
      this,
    );
  }
}

abstract class _ContractListEntity implements ContractListEntity {
  const factory _ContractListEntity(
      {@JsonKey(name: 'opposite_lists') final List<OppositeList>? oppositeLists,
      @JsonKey(name: 'user_info') final UserInfo? userInfo,
      @JsonKey(name: 'unbind_coin') final String? unbindCoin,
      @JsonKey(name: 'max_seat') final String? maxSeat,
      @JsonKey(name: 'bind_num') final String? bindNum,
      @JsonKey(name: 'relationship_desc') final String? relationshipDesc,
      @JsonKey(name: 'lock_num')
      final String? lockNum}) = _$ContractListEntityImpl;

  factory _ContractListEntity.fromJson(Map<String, dynamic> json) =
      _$ContractListEntityImpl.fromJson;

  @override
  @JsonKey(name: 'opposite_lists')
  List<OppositeList>? get oppositeLists;
  @override
  @JsonKey(name: 'user_info')
  UserInfo? get userInfo;
  @override
  @JsonKey(name: 'unbind_coin')
  String? get unbindCoin;
  @override
  @JsonKey(name: 'max_seat')
  String? get maxSeat;
  @override
  @JsonKey(name: 'bind_num')
  String? get bindNum;
  @override
  @JsonKey(name: 'relationship_desc')
  String? get relationshipDesc;
  @override
  @JsonKey(name: 'lock_num')
  String? get lockNum;
  @override
  @JsonKey(ignore: true)
  _$$ContractListEntityImplCopyWith<_$ContractListEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OppositeList _$OppositeListFromJson(Map<String, dynamic> json) {
  return _OppositeList.fromJson(json);
}

/// @nodoc
mixin _$OppositeList {
  String? get uid => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  @JsonKey(name: 'head_img')
  String? get headImg => throw _privateConstructorUsedError;
  String? get sex => throw _privateConstructorUsedError;
  String? get desc => throw _privateConstructorUsedError;
  String? get level => throw _privateConstructorUsedError;
  String? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'type_format')
  String? get typeFormat => throw _privateConstructorUsedError;
  String? get intimacy => throw _privateConstructorUsedError;
  @JsonKey(name: 'next_intimacy')
  String? get nextIntimacy => throw _privateConstructorUsedError;
  @JsonKey(name: 'diff_intimacy')
  String? get diffIntimacy => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OppositeListCopyWith<OppositeList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OppositeListCopyWith<$Res> {
  factory $OppositeListCopyWith(
          OppositeList value, $Res Function(OppositeList) then) =
      _$OppositeListCopyWithImpl<$Res, OppositeList>;
  @useResult
  $Res call(
      {String? uid,
      String? nickname,
      @JsonKey(name: 'head_img') String? headImg,
      String? sex,
      String? desc,
      String? level,
      String? type,
      @JsonKey(name: 'type_format') String? typeFormat,
      String? intimacy,
      @JsonKey(name: 'next_intimacy') String? nextIntimacy,
      @JsonKey(name: 'diff_intimacy') String? diffIntimacy});
}

/// @nodoc
class _$OppositeListCopyWithImpl<$Res, $Val extends OppositeList>
    implements $OppositeListCopyWith<$Res> {
  _$OppositeListCopyWithImpl(this._value, this._then);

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
    Object? desc = freezed,
    Object? level = freezed,
    Object? type = freezed,
    Object? typeFormat = freezed,
    Object? intimacy = freezed,
    Object? nextIntimacy = freezed,
    Object? diffIntimacy = freezed,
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
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
      level: freezed == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      typeFormat: freezed == typeFormat
          ? _value.typeFormat
          : typeFormat // ignore: cast_nullable_to_non_nullable
              as String?,
      intimacy: freezed == intimacy
          ? _value.intimacy
          : intimacy // ignore: cast_nullable_to_non_nullable
              as String?,
      nextIntimacy: freezed == nextIntimacy
          ? _value.nextIntimacy
          : nextIntimacy // ignore: cast_nullable_to_non_nullable
              as String?,
      diffIntimacy: freezed == diffIntimacy
          ? _value.diffIntimacy
          : diffIntimacy // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OppositeListImplCopyWith<$Res>
    implements $OppositeListCopyWith<$Res> {
  factory _$$OppositeListImplCopyWith(
          _$OppositeListImpl value, $Res Function(_$OppositeListImpl) then) =
      __$$OppositeListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? uid,
      String? nickname,
      @JsonKey(name: 'head_img') String? headImg,
      String? sex,
      String? desc,
      String? level,
      String? type,
      @JsonKey(name: 'type_format') String? typeFormat,
      String? intimacy,
      @JsonKey(name: 'next_intimacy') String? nextIntimacy,
      @JsonKey(name: 'diff_intimacy') String? diffIntimacy});
}

/// @nodoc
class __$$OppositeListImplCopyWithImpl<$Res>
    extends _$OppositeListCopyWithImpl<$Res, _$OppositeListImpl>
    implements _$$OppositeListImplCopyWith<$Res> {
  __$$OppositeListImplCopyWithImpl(
      _$OppositeListImpl _value, $Res Function(_$OppositeListImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? nickname = freezed,
    Object? headImg = freezed,
    Object? sex = freezed,
    Object? desc = freezed,
    Object? level = freezed,
    Object? type = freezed,
    Object? typeFormat = freezed,
    Object? intimacy = freezed,
    Object? nextIntimacy = freezed,
    Object? diffIntimacy = freezed,
  }) {
    return _then(_$OppositeListImpl(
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
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
      level: freezed == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      typeFormat: freezed == typeFormat
          ? _value.typeFormat
          : typeFormat // ignore: cast_nullable_to_non_nullable
              as String?,
      intimacy: freezed == intimacy
          ? _value.intimacy
          : intimacy // ignore: cast_nullable_to_non_nullable
              as String?,
      nextIntimacy: freezed == nextIntimacy
          ? _value.nextIntimacy
          : nextIntimacy // ignore: cast_nullable_to_non_nullable
              as String?,
      diffIntimacy: freezed == diffIntimacy
          ? _value.diffIntimacy
          : diffIntimacy // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OppositeListImpl implements _OppositeList {
  const _$OppositeListImpl(
      {this.uid,
      this.nickname,
      @JsonKey(name: 'head_img') this.headImg,
      this.sex,
      this.desc,
      this.level,
      this.type,
      @JsonKey(name: 'type_format') this.typeFormat,
      this.intimacy,
      @JsonKey(name: 'next_intimacy') this.nextIntimacy,
      @JsonKey(name: 'diff_intimacy') this.diffIntimacy});

  factory _$OppositeListImpl.fromJson(Map<String, dynamic> json) =>
      _$$OppositeListImplFromJson(json);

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
  final String? desc;
  @override
  final String? level;
  @override
  final String? type;
  @override
  @JsonKey(name: 'type_format')
  final String? typeFormat;
  @override
  final String? intimacy;
  @override
  @JsonKey(name: 'next_intimacy')
  final String? nextIntimacy;
  @override
  @JsonKey(name: 'diff_intimacy')
  final String? diffIntimacy;

  @override
  String toString() {
    return 'OppositeList(uid: $uid, nickname: $nickname, headImg: $headImg, sex: $sex, desc: $desc, level: $level, type: $type, typeFormat: $typeFormat, intimacy: $intimacy, nextIntimacy: $nextIntimacy, diffIntimacy: $diffIntimacy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OppositeListImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.headImg, headImg) || other.headImg == headImg) &&
            (identical(other.sex, sex) || other.sex == sex) &&
            (identical(other.desc, desc) || other.desc == desc) &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.typeFormat, typeFormat) ||
                other.typeFormat == typeFormat) &&
            (identical(other.intimacy, intimacy) ||
                other.intimacy == intimacy) &&
            (identical(other.nextIntimacy, nextIntimacy) ||
                other.nextIntimacy == nextIntimacy) &&
            (identical(other.diffIntimacy, diffIntimacy) ||
                other.diffIntimacy == diffIntimacy));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, uid, nickname, headImg, sex,
      desc, level, type, typeFormat, intimacy, nextIntimacy, diffIntimacy);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OppositeListImplCopyWith<_$OppositeListImpl> get copyWith =>
      __$$OppositeListImplCopyWithImpl<_$OppositeListImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OppositeListImplToJson(
      this,
    );
  }
}

abstract class _OppositeList implements OppositeList {
  const factory _OppositeList(
          {final String? uid,
          final String? nickname,
          @JsonKey(name: 'head_img') final String? headImg,
          final String? sex,
          final String? desc,
          final String? level,
          final String? type,
          @JsonKey(name: 'type_format') final String? typeFormat,
          final String? intimacy,
          @JsonKey(name: 'next_intimacy') final String? nextIntimacy,
          @JsonKey(name: 'diff_intimacy') final String? diffIntimacy}) =
      _$OppositeListImpl;

  factory _OppositeList.fromJson(Map<String, dynamic> json) =
      _$OppositeListImpl.fromJson;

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
  String? get desc;
  @override
  String? get level;
  @override
  String? get type;
  @override
  @JsonKey(name: 'type_format')
  String? get typeFormat;
  @override
  String? get intimacy;
  @override
  @JsonKey(name: 'next_intimacy')
  String? get nextIntimacy;
  @override
  @JsonKey(name: 'diff_intimacy')
  String? get diffIntimacy;
  @override
  @JsonKey(ignore: true)
  _$$OppositeListImplCopyWith<_$OppositeListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserInfo _$UserInfoFromJson(Map<String, dynamic> json) {
  return _UserInfo.fromJson(json);
}

/// @nodoc
mixin _$UserInfo {
  String? get uid => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get sex => throw _privateConstructorUsedError;
  String? get desc => throw _privateConstructorUsedError;
  @JsonKey(name: 'head_img')
  String? get headImg => throw _privateConstructorUsedError;
  @JsonKey(name: 'show_relationship_card')
  String? get showRCard => throw _privateConstructorUsedError;
  @JsonKey(name: 'hidden_relationship')
  String? get hiddenRelation => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserInfoCopyWith<UserInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserInfoCopyWith<$Res> {
  factory $UserInfoCopyWith(UserInfo value, $Res Function(UserInfo) then) =
      _$UserInfoCopyWithImpl<$Res, UserInfo>;
  @useResult
  $Res call(
      {String? uid,
      String? nickname,
      String? sex,
      String? desc,
      @JsonKey(name: 'head_img') String? headImg,
      @JsonKey(name: 'show_relationship_card') String? showRCard,
      @JsonKey(name: 'hidden_relationship') String? hiddenRelation});
}

/// @nodoc
class _$UserInfoCopyWithImpl<$Res, $Val extends UserInfo>
    implements $UserInfoCopyWith<$Res> {
  _$UserInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? nickname = freezed,
    Object? sex = freezed,
    Object? desc = freezed,
    Object? headImg = freezed,
    Object? showRCard = freezed,
    Object? hiddenRelation = freezed,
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
      sex: freezed == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as String?,
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
      headImg: freezed == headImg
          ? _value.headImg
          : headImg // ignore: cast_nullable_to_non_nullable
              as String?,
      showRCard: freezed == showRCard
          ? _value.showRCard
          : showRCard // ignore: cast_nullable_to_non_nullable
              as String?,
      hiddenRelation: freezed == hiddenRelation
          ? _value.hiddenRelation
          : hiddenRelation // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserInfoImplCopyWith<$Res>
    implements $UserInfoCopyWith<$Res> {
  factory _$$UserInfoImplCopyWith(
          _$UserInfoImpl value, $Res Function(_$UserInfoImpl) then) =
      __$$UserInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? uid,
      String? nickname,
      String? sex,
      String? desc,
      @JsonKey(name: 'head_img') String? headImg,
      @JsonKey(name: 'show_relationship_card') String? showRCard,
      @JsonKey(name: 'hidden_relationship') String? hiddenRelation});
}

/// @nodoc
class __$$UserInfoImplCopyWithImpl<$Res>
    extends _$UserInfoCopyWithImpl<$Res, _$UserInfoImpl>
    implements _$$UserInfoImplCopyWith<$Res> {
  __$$UserInfoImplCopyWithImpl(
      _$UserInfoImpl _value, $Res Function(_$UserInfoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? nickname = freezed,
    Object? sex = freezed,
    Object? desc = freezed,
    Object? headImg = freezed,
    Object? showRCard = freezed,
    Object? hiddenRelation = freezed,
  }) {
    return _then(_$UserInfoImpl(
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: freezed == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as String?,
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
      headImg: freezed == headImg
          ? _value.headImg
          : headImg // ignore: cast_nullable_to_non_nullable
              as String?,
      showRCard: freezed == showRCard
          ? _value.showRCard
          : showRCard // ignore: cast_nullable_to_non_nullable
              as String?,
      hiddenRelation: freezed == hiddenRelation
          ? _value.hiddenRelation
          : hiddenRelation // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserInfoImpl implements _UserInfo {
  const _$UserInfoImpl(
      {this.uid,
      this.nickname,
      this.sex,
      this.desc,
      @JsonKey(name: 'head_img') this.headImg,
      @JsonKey(name: 'show_relationship_card') this.showRCard,
      @JsonKey(name: 'hidden_relationship') this.hiddenRelation});

  factory _$UserInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserInfoImplFromJson(json);

  @override
  final String? uid;
  @override
  final String? nickname;
  @override
  final String? sex;
  @override
  final String? desc;
  @override
  @JsonKey(name: 'head_img')
  final String? headImg;
  @override
  @JsonKey(name: 'show_relationship_card')
  final String? showRCard;
  @override
  @JsonKey(name: 'hidden_relationship')
  final String? hiddenRelation;

  @override
  String toString() {
    return 'UserInfo(uid: $uid, nickname: $nickname, sex: $sex, desc: $desc, headImg: $headImg, showRCard: $showRCard, hiddenRelation: $hiddenRelation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserInfoImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.sex, sex) || other.sex == sex) &&
            (identical(other.desc, desc) || other.desc == desc) &&
            (identical(other.headImg, headImg) || other.headImg == headImg) &&
            (identical(other.showRCard, showRCard) ||
                other.showRCard == showRCard) &&
            (identical(other.hiddenRelation, hiddenRelation) ||
                other.hiddenRelation == hiddenRelation));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, uid, nickname, sex, desc,
      headImg, showRCard, hiddenRelation);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserInfoImplCopyWith<_$UserInfoImpl> get copyWith =>
      __$$UserInfoImplCopyWithImpl<_$UserInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserInfoImplToJson(
      this,
    );
  }
}

abstract class _UserInfo implements UserInfo {
  const factory _UserInfo(
          {final String? uid,
          final String? nickname,
          final String? sex,
          final String? desc,
          @JsonKey(name: 'head_img') final String? headImg,
          @JsonKey(name: 'show_relationship_card') final String? showRCard,
          @JsonKey(name: 'hidden_relationship') final String? hiddenRelation}) =
      _$UserInfoImpl;

  factory _UserInfo.fromJson(Map<String, dynamic> json) =
      _$UserInfoImpl.fromJson;

  @override
  String? get uid;
  @override
  String? get nickname;
  @override
  String? get sex;
  @override
  String? get desc;
  @override
  @JsonKey(name: 'head_img')
  String? get headImg;
  @override
  @JsonKey(name: 'show_relationship_card')
  String? get showRCard;
  @override
  @JsonKey(name: 'hidden_relationship')
  String? get hiddenRelation;
  @override
  @JsonKey(ignore: true)
  _$$UserInfoImplCopyWith<_$UserInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
