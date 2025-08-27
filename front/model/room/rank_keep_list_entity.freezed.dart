// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rank_keep_list_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RankKeepListEntity _$RankKeepListEntityFromJson(Map<String, dynamic> json) {
  return _RankKeepListEntity.fromJson(json);
}

/// @nodoc
mixin _$RankKeepListEntity {
  List<ListElement>? get list => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RankKeepListEntityCopyWith<RankKeepListEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RankKeepListEntityCopyWith<$Res> {
  factory $RankKeepListEntityCopyWith(
          RankKeepListEntity value, $Res Function(RankKeepListEntity) then) =
      _$RankKeepListEntityCopyWithImpl<$Res, RankKeepListEntity>;
  @useResult
  $Res call({List<ListElement>? list});
}

/// @nodoc
class _$RankKeepListEntityCopyWithImpl<$Res, $Val extends RankKeepListEntity>
    implements $RankKeepListEntityCopyWith<$Res> {
  _$RankKeepListEntityCopyWithImpl(this._value, this._then);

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
              as List<ListElement>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RankKeepListEntityImplCopyWith<$Res>
    implements $RankKeepListEntityCopyWith<$Res> {
  factory _$$RankKeepListEntityImplCopyWith(_$RankKeepListEntityImpl value,
          $Res Function(_$RankKeepListEntityImpl) then) =
      __$$RankKeepListEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ListElement>? list});
}

/// @nodoc
class __$$RankKeepListEntityImplCopyWithImpl<$Res>
    extends _$RankKeepListEntityCopyWithImpl<$Res, _$RankKeepListEntityImpl>
    implements _$$RankKeepListEntityImplCopyWith<$Res> {
  __$$RankKeepListEntityImplCopyWithImpl(_$RankKeepListEntityImpl _value,
      $Res Function(_$RankKeepListEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_$RankKeepListEntityImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<ListElement>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RankKeepListEntityImpl implements _RankKeepListEntity {
  const _$RankKeepListEntityImpl({final List<ListElement>? list})
      : _list = list;

  factory _$RankKeepListEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$RankKeepListEntityImplFromJson(json);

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
    return 'RankKeepListEntity(list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RankKeepListEntityImpl &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RankKeepListEntityImplCopyWith<_$RankKeepListEntityImpl> get copyWith =>
      __$$RankKeepListEntityImplCopyWithImpl<_$RankKeepListEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RankKeepListEntityImplToJson(
      this,
    );
  }
}

abstract class _RankKeepListEntity implements RankKeepListEntity {
  const factory _RankKeepListEntity({final List<ListElement>? list}) =
      _$RankKeepListEntityImpl;

  factory _RankKeepListEntity.fromJson(Map<String, dynamic> json) =
      _$RankKeepListEntityImpl.fromJson;

  @override
  List<ListElement>? get list;
  @override
  @JsonKey(ignore: true)
  _$$RankKeepListEntityImplCopyWith<_$RankKeepListEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ListElement _$ListElementFromJson(Map<String, dynamic> json) {
  return _ListElement.fromJson(json);
}

/// @nodoc
mixin _$ListElement {
  String? get rid => throw _privateConstructorUsedError;
  @JsonKey(name: "r_nickname")
  String? get rNickname => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;
  @JsonKey(name: "u_nickname")
  String? get uNickname => throw _privateConstructorUsedError;
  @JsonKey(name: "u_avatar")
  String? get uAvatar => throw _privateConstructorUsedError;
  String? get tuid => throw _privateConstructorUsedError;
  @JsonKey(name: "t_nickname")
  String? get tNickname => throw _privateConstructorUsedError;
  @JsonKey(name: "t_avatar")
  String? get tAvatar => throw _privateConstructorUsedError;
  @JsonKey(name: "gift_name")
  String? get giftName => throw _privateConstructorUsedError;
  @JsonKey(name: "gift_img")
  String? get giftImg => throw _privateConstructorUsedError;
  @JsonKey(name: "gift_num")
  String? get giftNum => throw _privateConstructorUsedError;
  @JsonKey(name: "in_room")
  String? get inRoom => throw _privateConstructorUsedError;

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
      {String? rid,
      @JsonKey(name: "r_nickname") String? rNickname,
      String? uid,
      @JsonKey(name: "u_nickname") String? uNickname,
      @JsonKey(name: "u_avatar") String? uAvatar,
      String? tuid,
      @JsonKey(name: "t_nickname") String? tNickname,
      @JsonKey(name: "t_avatar") String? tAvatar,
      @JsonKey(name: "gift_name") String? giftName,
      @JsonKey(name: "gift_img") String? giftImg,
      @JsonKey(name: "gift_num") String? giftNum,
      @JsonKey(name: "in_room") String? inRoom});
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
    Object? rid = freezed,
    Object? rNickname = freezed,
    Object? uid = freezed,
    Object? uNickname = freezed,
    Object? uAvatar = freezed,
    Object? tuid = freezed,
    Object? tNickname = freezed,
    Object? tAvatar = freezed,
    Object? giftName = freezed,
    Object? giftImg = freezed,
    Object? giftNum = freezed,
    Object? inRoom = freezed,
  }) {
    return _then(_value.copyWith(
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
      rNickname: freezed == rNickname
          ? _value.rNickname
          : rNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      uNickname: freezed == uNickname
          ? _value.uNickname
          : uNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      uAvatar: freezed == uAvatar
          ? _value.uAvatar
          : uAvatar // ignore: cast_nullable_to_non_nullable
              as String?,
      tuid: freezed == tuid
          ? _value.tuid
          : tuid // ignore: cast_nullable_to_non_nullable
              as String?,
      tNickname: freezed == tNickname
          ? _value.tNickname
          : tNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      tAvatar: freezed == tAvatar
          ? _value.tAvatar
          : tAvatar // ignore: cast_nullable_to_non_nullable
              as String?,
      giftName: freezed == giftName
          ? _value.giftName
          : giftName // ignore: cast_nullable_to_non_nullable
              as String?,
      giftImg: freezed == giftImg
          ? _value.giftImg
          : giftImg // ignore: cast_nullable_to_non_nullable
              as String?,
      giftNum: freezed == giftNum
          ? _value.giftNum
          : giftNum // ignore: cast_nullable_to_non_nullable
              as String?,
      inRoom: freezed == inRoom
          ? _value.inRoom
          : inRoom // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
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
      {String? rid,
      @JsonKey(name: "r_nickname") String? rNickname,
      String? uid,
      @JsonKey(name: "u_nickname") String? uNickname,
      @JsonKey(name: "u_avatar") String? uAvatar,
      String? tuid,
      @JsonKey(name: "t_nickname") String? tNickname,
      @JsonKey(name: "t_avatar") String? tAvatar,
      @JsonKey(name: "gift_name") String? giftName,
      @JsonKey(name: "gift_img") String? giftImg,
      @JsonKey(name: "gift_num") String? giftNum,
      @JsonKey(name: "in_room") String? inRoom});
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
    Object? rid = freezed,
    Object? rNickname = freezed,
    Object? uid = freezed,
    Object? uNickname = freezed,
    Object? uAvatar = freezed,
    Object? tuid = freezed,
    Object? tNickname = freezed,
    Object? tAvatar = freezed,
    Object? giftName = freezed,
    Object? giftImg = freezed,
    Object? giftNum = freezed,
    Object? inRoom = freezed,
  }) {
    return _then(_$ListElementImpl(
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
      rNickname: freezed == rNickname
          ? _value.rNickname
          : rNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      uNickname: freezed == uNickname
          ? _value.uNickname
          : uNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      uAvatar: freezed == uAvatar
          ? _value.uAvatar
          : uAvatar // ignore: cast_nullable_to_non_nullable
              as String?,
      tuid: freezed == tuid
          ? _value.tuid
          : tuid // ignore: cast_nullable_to_non_nullable
              as String?,
      tNickname: freezed == tNickname
          ? _value.tNickname
          : tNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      tAvatar: freezed == tAvatar
          ? _value.tAvatar
          : tAvatar // ignore: cast_nullable_to_non_nullable
              as String?,
      giftName: freezed == giftName
          ? _value.giftName
          : giftName // ignore: cast_nullable_to_non_nullable
              as String?,
      giftImg: freezed == giftImg
          ? _value.giftImg
          : giftImg // ignore: cast_nullable_to_non_nullable
              as String?,
      giftNum: freezed == giftNum
          ? _value.giftNum
          : giftNum // ignore: cast_nullable_to_non_nullable
              as String?,
      inRoom: freezed == inRoom
          ? _value.inRoom
          : inRoom // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListElementImpl implements _ListElement {
  const _$ListElementImpl(
      {this.rid,
      @JsonKey(name: "r_nickname") this.rNickname,
      this.uid,
      @JsonKey(name: "u_nickname") this.uNickname,
      @JsonKey(name: "u_avatar") this.uAvatar,
      this.tuid,
      @JsonKey(name: "t_nickname") this.tNickname,
      @JsonKey(name: "t_avatar") this.tAvatar,
      @JsonKey(name: "gift_name") this.giftName,
      @JsonKey(name: "gift_img") this.giftImg,
      @JsonKey(name: "gift_num") this.giftNum,
      @JsonKey(name: "in_room") this.inRoom});

  factory _$ListElementImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListElementImplFromJson(json);

  @override
  final String? rid;
  @override
  @JsonKey(name: "r_nickname")
  final String? rNickname;
  @override
  final String? uid;
  @override
  @JsonKey(name: "u_nickname")
  final String? uNickname;
  @override
  @JsonKey(name: "u_avatar")
  final String? uAvatar;
  @override
  final String? tuid;
  @override
  @JsonKey(name: "t_nickname")
  final String? tNickname;
  @override
  @JsonKey(name: "t_avatar")
  final String? tAvatar;
  @override
  @JsonKey(name: "gift_name")
  final String? giftName;
  @override
  @JsonKey(name: "gift_img")
  final String? giftImg;
  @override
  @JsonKey(name: "gift_num")
  final String? giftNum;
  @override
  @JsonKey(name: "in_room")
  final String? inRoom;

  @override
  String toString() {
    return 'ListElement(rid: $rid, rNickname: $rNickname, uid: $uid, uNickname: $uNickname, uAvatar: $uAvatar, tuid: $tuid, tNickname: $tNickname, tAvatar: $tAvatar, giftName: $giftName, giftImg: $giftImg, giftNum: $giftNum, inRoom: $inRoom)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListElementImpl &&
            (identical(other.rid, rid) || other.rid == rid) &&
            (identical(other.rNickname, rNickname) ||
                other.rNickname == rNickname) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.uNickname, uNickname) ||
                other.uNickname == uNickname) &&
            (identical(other.uAvatar, uAvatar) || other.uAvatar == uAvatar) &&
            (identical(other.tuid, tuid) || other.tuid == tuid) &&
            (identical(other.tNickname, tNickname) ||
                other.tNickname == tNickname) &&
            (identical(other.tAvatar, tAvatar) || other.tAvatar == tAvatar) &&
            (identical(other.giftName, giftName) ||
                other.giftName == giftName) &&
            (identical(other.giftImg, giftImg) || other.giftImg == giftImg) &&
            (identical(other.giftNum, giftNum) || other.giftNum == giftNum) &&
            (identical(other.inRoom, inRoom) || other.inRoom == inRoom));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, rid, rNickname, uid, uNickname,
      uAvatar, tuid, tNickname, tAvatar, giftName, giftImg, giftNum, inRoom);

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
      {final String? rid,
      @JsonKey(name: "r_nickname") final String? rNickname,
      final String? uid,
      @JsonKey(name: "u_nickname") final String? uNickname,
      @JsonKey(name: "u_avatar") final String? uAvatar,
      final String? tuid,
      @JsonKey(name: "t_nickname") final String? tNickname,
      @JsonKey(name: "t_avatar") final String? tAvatar,
      @JsonKey(name: "gift_name") final String? giftName,
      @JsonKey(name: "gift_img") final String? giftImg,
      @JsonKey(name: "gift_num") final String? giftNum,
      @JsonKey(name: "in_room") final String? inRoom}) = _$ListElementImpl;

  factory _ListElement.fromJson(Map<String, dynamic> json) =
      _$ListElementImpl.fromJson;

  @override
  String? get rid;
  @override
  @JsonKey(name: "r_nickname")
  String? get rNickname;
  @override
  String? get uid;
  @override
  @JsonKey(name: "u_nickname")
  String? get uNickname;
  @override
  @JsonKey(name: "u_avatar")
  String? get uAvatar;
  @override
  String? get tuid;
  @override
  @JsonKey(name: "t_nickname")
  String? get tNickname;
  @override
  @JsonKey(name: "t_avatar")
  String? get tAvatar;
  @override
  @JsonKey(name: "gift_name")
  String? get giftName;
  @override
  @JsonKey(name: "gift_img")
  String? get giftImg;
  @override
  @JsonKey(name: "gift_num")
  String? get giftNum;
  @override
  @JsonKey(name: "in_room")
  String? get inRoom;
  @override
  @JsonKey(ignore: true)
  _$$ListElementImplCopyWith<_$ListElementImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
