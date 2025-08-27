// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room_more_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoomMoreEntity _$RoomMoreEntityFromJson(Map<String, dynamic> json) {
  return _RoomMoreEntity.fromJson(json);
}

/// @nodoc
mixin _$RoomMoreEntity {
  List<LabelList>? get labelList => throw _privateConstructorUsedError;
  List<FollowRoomList>? get followRoomList =>
      throw _privateConstructorUsedError;
  List<RecRoomList>? get recRoomList => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomMoreEntityCopyWith<RoomMoreEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomMoreEntityCopyWith<$Res> {
  factory $RoomMoreEntityCopyWith(
          RoomMoreEntity value, $Res Function(RoomMoreEntity) then) =
      _$RoomMoreEntityCopyWithImpl<$Res, RoomMoreEntity>;
  @useResult
  $Res call(
      {List<LabelList>? labelList,
      List<FollowRoomList>? followRoomList,
      List<RecRoomList>? recRoomList});
}

/// @nodoc
class _$RoomMoreEntityCopyWithImpl<$Res, $Val extends RoomMoreEntity>
    implements $RoomMoreEntityCopyWith<$Res> {
  _$RoomMoreEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? labelList = freezed,
    Object? followRoomList = freezed,
    Object? recRoomList = freezed,
  }) {
    return _then(_value.copyWith(
      labelList: freezed == labelList
          ? _value.labelList
          : labelList // ignore: cast_nullable_to_non_nullable
              as List<LabelList>?,
      followRoomList: freezed == followRoomList
          ? _value.followRoomList
          : followRoomList // ignore: cast_nullable_to_non_nullable
              as List<FollowRoomList>?,
      recRoomList: freezed == recRoomList
          ? _value.recRoomList
          : recRoomList // ignore: cast_nullable_to_non_nullable
              as List<RecRoomList>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoomMoreEntityImplCopyWith<$Res>
    implements $RoomMoreEntityCopyWith<$Res> {
  factory _$$RoomMoreEntityImplCopyWith(_$RoomMoreEntityImpl value,
          $Res Function(_$RoomMoreEntityImpl) then) =
      __$$RoomMoreEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<LabelList>? labelList,
      List<FollowRoomList>? followRoomList,
      List<RecRoomList>? recRoomList});
}

/// @nodoc
class __$$RoomMoreEntityImplCopyWithImpl<$Res>
    extends _$RoomMoreEntityCopyWithImpl<$Res, _$RoomMoreEntityImpl>
    implements _$$RoomMoreEntityImplCopyWith<$Res> {
  __$$RoomMoreEntityImplCopyWithImpl(
      _$RoomMoreEntityImpl _value, $Res Function(_$RoomMoreEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? labelList = freezed,
    Object? followRoomList = freezed,
    Object? recRoomList = freezed,
  }) {
    return _then(_$RoomMoreEntityImpl(
      labelList: freezed == labelList
          ? _value._labelList
          : labelList // ignore: cast_nullable_to_non_nullable
              as List<LabelList>?,
      followRoomList: freezed == followRoomList
          ? _value._followRoomList
          : followRoomList // ignore: cast_nullable_to_non_nullable
              as List<FollowRoomList>?,
      recRoomList: freezed == recRoomList
          ? _value._recRoomList
          : recRoomList // ignore: cast_nullable_to_non_nullable
              as List<RecRoomList>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomMoreEntityImpl implements _RoomMoreEntity {
  const _$RoomMoreEntityImpl(
      {final List<LabelList>? labelList,
      final List<FollowRoomList>? followRoomList,
      final List<RecRoomList>? recRoomList})
      : _labelList = labelList,
        _followRoomList = followRoomList,
        _recRoomList = recRoomList;

  factory _$RoomMoreEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomMoreEntityImplFromJson(json);

  final List<LabelList>? _labelList;
  @override
  List<LabelList>? get labelList {
    final value = _labelList;
    if (value == null) return null;
    if (_labelList is EqualUnmodifiableListView) return _labelList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<FollowRoomList>? _followRoomList;
  @override
  List<FollowRoomList>? get followRoomList {
    final value = _followRoomList;
    if (value == null) return null;
    if (_followRoomList is EqualUnmodifiableListView) return _followRoomList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<RecRoomList>? _recRoomList;
  @override
  List<RecRoomList>? get recRoomList {
    final value = _recRoomList;
    if (value == null) return null;
    if (_recRoomList is EqualUnmodifiableListView) return _recRoomList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'RoomMoreEntity(labelList: $labelList, followRoomList: $followRoomList, recRoomList: $recRoomList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomMoreEntityImpl &&
            const DeepCollectionEquality()
                .equals(other._labelList, _labelList) &&
            const DeepCollectionEquality()
                .equals(other._followRoomList, _followRoomList) &&
            const DeepCollectionEquality()
                .equals(other._recRoomList, _recRoomList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_labelList),
      const DeepCollectionEquality().hash(_followRoomList),
      const DeepCollectionEquality().hash(_recRoomList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomMoreEntityImplCopyWith<_$RoomMoreEntityImpl> get copyWith =>
      __$$RoomMoreEntityImplCopyWithImpl<_$RoomMoreEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomMoreEntityImplToJson(
      this,
    );
  }
}

abstract class _RoomMoreEntity implements RoomMoreEntity {
  const factory _RoomMoreEntity(
      {final List<LabelList>? labelList,
      final List<FollowRoomList>? followRoomList,
      final List<RecRoomList>? recRoomList}) = _$RoomMoreEntityImpl;

  factory _RoomMoreEntity.fromJson(Map<String, dynamic> json) =
      _$RoomMoreEntityImpl.fromJson;

  @override
  List<LabelList>? get labelList;
  @override
  List<FollowRoomList>? get followRoomList;
  @override
  List<RecRoomList>? get recRoomList;
  @override
  @JsonKey(ignore: true)
  _$$RoomMoreEntityImplCopyWith<_$RoomMoreEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FollowRoomList _$FollowRoomListFromJson(Map<String, dynamic> json) {
  return _FollowRoomList.fromJson(json);
}

/// @nodoc
mixin _$FollowRoomList {
  String? get rid => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FollowRoomListCopyWith<FollowRoomList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FollowRoomListCopyWith<$Res> {
  factory $FollowRoomListCopyWith(
          FollowRoomList value, $Res Function(FollowRoomList) then) =
      _$FollowRoomListCopyWithImpl<$Res, FollowRoomList>;
  @useResult
  $Res call({String? rid, String? uid, String? avatar});
}

/// @nodoc
class _$FollowRoomListCopyWithImpl<$Res, $Val extends FollowRoomList>
    implements $FollowRoomListCopyWith<$Res> {
  _$FollowRoomListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rid = freezed,
    Object? uid = freezed,
    Object? avatar = freezed,
  }) {
    return _then(_value.copyWith(
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FollowRoomListImplCopyWith<$Res>
    implements $FollowRoomListCopyWith<$Res> {
  factory _$$FollowRoomListImplCopyWith(_$FollowRoomListImpl value,
          $Res Function(_$FollowRoomListImpl) then) =
      __$$FollowRoomListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? rid, String? uid, String? avatar});
}

/// @nodoc
class __$$FollowRoomListImplCopyWithImpl<$Res>
    extends _$FollowRoomListCopyWithImpl<$Res, _$FollowRoomListImpl>
    implements _$$FollowRoomListImplCopyWith<$Res> {
  __$$FollowRoomListImplCopyWithImpl(
      _$FollowRoomListImpl _value, $Res Function(_$FollowRoomListImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rid = freezed,
    Object? uid = freezed,
    Object? avatar = freezed,
  }) {
    return _then(_$FollowRoomListImpl(
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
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
class _$FollowRoomListImpl implements _FollowRoomList {
  const _$FollowRoomListImpl({this.rid, this.uid, this.avatar});

  factory _$FollowRoomListImpl.fromJson(Map<String, dynamic> json) =>
      _$$FollowRoomListImplFromJson(json);

  @override
  final String? rid;
  @override
  final String? uid;
  @override
  final String? avatar;

  @override
  String toString() {
    return 'FollowRoomList(rid: $rid, uid: $uid, avatar: $avatar)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FollowRoomListImpl &&
            (identical(other.rid, rid) || other.rid == rid) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.avatar, avatar) || other.avatar == avatar));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, rid, uid, avatar);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FollowRoomListImplCopyWith<_$FollowRoomListImpl> get copyWith =>
      __$$FollowRoomListImplCopyWithImpl<_$FollowRoomListImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FollowRoomListImplToJson(
      this,
    );
  }
}

abstract class _FollowRoomList implements FollowRoomList {
  const factory _FollowRoomList(
      {final String? rid,
      final String? uid,
      final String? avatar}) = _$FollowRoomListImpl;

  factory _FollowRoomList.fromJson(Map<String, dynamic> json) =
      _$FollowRoomListImpl.fromJson;

  @override
  String? get rid;
  @override
  String? get uid;
  @override
  String? get avatar;
  @override
  @JsonKey(ignore: true)
  _$$FollowRoomListImplCopyWith<_$FollowRoomListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LabelList _$LabelListFromJson(Map<String, dynamic> json) {
  return _LabelList.fromJson(json);
}

/// @nodoc
mixin _$LabelList {
  String? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get pic => throw _privateConstructorUsedError;
  String? get picSmall => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LabelListCopyWith<LabelList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LabelListCopyWith<$Res> {
  factory $LabelListCopyWith(LabelList value, $Res Function(LabelList) then) =
      _$LabelListCopyWithImpl<$Res, LabelList>;
  @useResult
  $Res call(
      {String? id, String? name, String? pic, String? picSmall, String? color});
}

/// @nodoc
class _$LabelListCopyWithImpl<$Res, $Val extends LabelList>
    implements $LabelListCopyWith<$Res> {
  _$LabelListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? pic = freezed,
    Object? picSmall = freezed,
    Object? color = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      pic: freezed == pic
          ? _value.pic
          : pic // ignore: cast_nullable_to_non_nullable
              as String?,
      picSmall: freezed == picSmall
          ? _value.picSmall
          : picSmall // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LabelListImplCopyWith<$Res>
    implements $LabelListCopyWith<$Res> {
  factory _$$LabelListImplCopyWith(
          _$LabelListImpl value, $Res Function(_$LabelListImpl) then) =
      __$$LabelListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id, String? name, String? pic, String? picSmall, String? color});
}

/// @nodoc
class __$$LabelListImplCopyWithImpl<$Res>
    extends _$LabelListCopyWithImpl<$Res, _$LabelListImpl>
    implements _$$LabelListImplCopyWith<$Res> {
  __$$LabelListImplCopyWithImpl(
      _$LabelListImpl _value, $Res Function(_$LabelListImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? pic = freezed,
    Object? picSmall = freezed,
    Object? color = freezed,
  }) {
    return _then(_$LabelListImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      pic: freezed == pic
          ? _value.pic
          : pic // ignore: cast_nullable_to_non_nullable
              as String?,
      picSmall: freezed == picSmall
          ? _value.picSmall
          : picSmall // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LabelListImpl implements _LabelList {
  const _$LabelListImpl(
      {this.id, this.name, this.pic, this.picSmall, this.color});

  factory _$LabelListImpl.fromJson(Map<String, dynamic> json) =>
      _$$LabelListImplFromJson(json);

  @override
  final String? id;
  @override
  final String? name;
  @override
  final String? pic;
  @override
  final String? picSmall;
  @override
  final String? color;

  @override
  String toString() {
    return 'LabelList(id: $id, name: $name, pic: $pic, picSmall: $picSmall, color: $color)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LabelListImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.pic, pic) || other.pic == pic) &&
            (identical(other.picSmall, picSmall) ||
                other.picSmall == picSmall) &&
            (identical(other.color, color) || other.color == color));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, pic, picSmall, color);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LabelListImplCopyWith<_$LabelListImpl> get copyWith =>
      __$$LabelListImplCopyWithImpl<_$LabelListImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LabelListImplToJson(
      this,
    );
  }
}

abstract class _LabelList implements LabelList {
  const factory _LabelList(
      {final String? id,
      final String? name,
      final String? pic,
      final String? picSmall,
      final String? color}) = _$LabelListImpl;

  factory _LabelList.fromJson(Map<String, dynamic> json) =
      _$LabelListImpl.fromJson;

  @override
  String? get id;
  @override
  String? get name;
  @override
  String? get pic;
  @override
  String? get picSmall;
  @override
  String? get color;
  @override
  @JsonKey(ignore: true)
  _$$LabelListImplCopyWith<_$LabelListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RecRoomList _$RecRoomListFromJson(Map<String, dynamic> json) {
  return _RecRoomList.fromJson(json);
}

/// @nodoc
mixin _$RecRoomList {
  String? get rid => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;
  String? get danaId => throw _privateConstructorUsedError;
  String? get poster => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  String? get desc => throw _privateConstructorUsedError;
  String? get heatNum => throw _privateConstructorUsedError;
  String? get labelId => throw _privateConstructorUsedError;
  String? get labelName => throw _privateConstructorUsedError;
  String? get labelNameIcon => throw _privateConstructorUsedError;
  String? get labelColor => throw _privateConstructorUsedError;
  List<dynamic>? get voiceList => throw _privateConstructorUsedError;
  String? get beautyUid => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RecRoomListCopyWith<RecRoomList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecRoomListCopyWith<$Res> {
  factory $RecRoomListCopyWith(
          RecRoomList value, $Res Function(RecRoomList) then) =
      _$RecRoomListCopyWithImpl<$Res, RecRoomList>;
  @useResult
  $Res call(
      {String? rid,
      String? uid,
      String? danaId,
      String? poster,
      String? avatar,
      String? title,
      String? desc,
      String? heatNum,
      String? labelId,
      String? labelName,
      String? labelNameIcon,
      String? labelColor,
      List<dynamic>? voiceList,
      String? beautyUid});
}

/// @nodoc
class _$RecRoomListCopyWithImpl<$Res, $Val extends RecRoomList>
    implements $RecRoomListCopyWith<$Res> {
  _$RecRoomListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rid = freezed,
    Object? uid = freezed,
    Object? danaId = freezed,
    Object? poster = freezed,
    Object? avatar = freezed,
    Object? title = freezed,
    Object? desc = freezed,
    Object? heatNum = freezed,
    Object? labelId = freezed,
    Object? labelName = freezed,
    Object? labelNameIcon = freezed,
    Object? labelColor = freezed,
    Object? voiceList = freezed,
    Object? beautyUid = freezed,
  }) {
    return _then(_value.copyWith(
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      danaId: freezed == danaId
          ? _value.danaId
          : danaId // ignore: cast_nullable_to_non_nullable
              as String?,
      poster: freezed == poster
          ? _value.poster
          : poster // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
      heatNum: freezed == heatNum
          ? _value.heatNum
          : heatNum // ignore: cast_nullable_to_non_nullable
              as String?,
      labelId: freezed == labelId
          ? _value.labelId
          : labelId // ignore: cast_nullable_to_non_nullable
              as String?,
      labelName: freezed == labelName
          ? _value.labelName
          : labelName // ignore: cast_nullable_to_non_nullable
              as String?,
      labelNameIcon: freezed == labelNameIcon
          ? _value.labelNameIcon
          : labelNameIcon // ignore: cast_nullable_to_non_nullable
              as String?,
      labelColor: freezed == labelColor
          ? _value.labelColor
          : labelColor // ignore: cast_nullable_to_non_nullable
              as String?,
      voiceList: freezed == voiceList
          ? _value.voiceList
          : voiceList // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
      beautyUid: freezed == beautyUid
          ? _value.beautyUid
          : beautyUid // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RecRoomListImplCopyWith<$Res>
    implements $RecRoomListCopyWith<$Res> {
  factory _$$RecRoomListImplCopyWith(
          _$RecRoomListImpl value, $Res Function(_$RecRoomListImpl) then) =
      __$$RecRoomListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? rid,
      String? uid,
      String? danaId,
      String? poster,
      String? avatar,
      String? title,
      String? desc,
      String? heatNum,
      String? labelId,
      String? labelName,
      String? labelNameIcon,
      String? labelColor,
      List<dynamic>? voiceList,
      String? beautyUid});
}

/// @nodoc
class __$$RecRoomListImplCopyWithImpl<$Res>
    extends _$RecRoomListCopyWithImpl<$Res, _$RecRoomListImpl>
    implements _$$RecRoomListImplCopyWith<$Res> {
  __$$RecRoomListImplCopyWithImpl(
      _$RecRoomListImpl _value, $Res Function(_$RecRoomListImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rid = freezed,
    Object? uid = freezed,
    Object? danaId = freezed,
    Object? poster = freezed,
    Object? avatar = freezed,
    Object? title = freezed,
    Object? desc = freezed,
    Object? heatNum = freezed,
    Object? labelId = freezed,
    Object? labelName = freezed,
    Object? labelNameIcon = freezed,
    Object? labelColor = freezed,
    Object? voiceList = freezed,
    Object? beautyUid = freezed,
  }) {
    return _then(_$RecRoomListImpl(
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      danaId: freezed == danaId
          ? _value.danaId
          : danaId // ignore: cast_nullable_to_non_nullable
              as String?,
      poster: freezed == poster
          ? _value.poster
          : poster // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
      heatNum: freezed == heatNum
          ? _value.heatNum
          : heatNum // ignore: cast_nullable_to_non_nullable
              as String?,
      labelId: freezed == labelId
          ? _value.labelId
          : labelId // ignore: cast_nullable_to_non_nullable
              as String?,
      labelName: freezed == labelName
          ? _value.labelName
          : labelName // ignore: cast_nullable_to_non_nullable
              as String?,
      labelNameIcon: freezed == labelNameIcon
          ? _value.labelNameIcon
          : labelNameIcon // ignore: cast_nullable_to_non_nullable
              as String?,
      labelColor: freezed == labelColor
          ? _value.labelColor
          : labelColor // ignore: cast_nullable_to_non_nullable
              as String?,
      voiceList: freezed == voiceList
          ? _value._voiceList
          : voiceList // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
      beautyUid: freezed == beautyUid
          ? _value.beautyUid
          : beautyUid // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RecRoomListImpl implements _RecRoomList {
  const _$RecRoomListImpl(
      {this.rid,
      this.uid,
      this.danaId,
      this.poster,
      this.avatar,
      this.title,
      this.desc,
      this.heatNum,
      this.labelId,
      this.labelName,
      this.labelNameIcon,
      this.labelColor,
      final List<dynamic>? voiceList,
      this.beautyUid})
      : _voiceList = voiceList;

  factory _$RecRoomListImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecRoomListImplFromJson(json);

  @override
  final String? rid;
  @override
  final String? uid;
  @override
  final String? danaId;
  @override
  final String? poster;
  @override
  final String? avatar;
  @override
  final String? title;
  @override
  final String? desc;
  @override
  final String? heatNum;
  @override
  final String? labelId;
  @override
  final String? labelName;
  @override
  final String? labelNameIcon;
  @override
  final String? labelColor;
  final List<dynamic>? _voiceList;
  @override
  List<dynamic>? get voiceList {
    final value = _voiceList;
    if (value == null) return null;
    if (_voiceList is EqualUnmodifiableListView) return _voiceList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? beautyUid;

  @override
  String toString() {
    return 'RecRoomList(rid: $rid, uid: $uid, danaId: $danaId, poster: $poster, avatar: $avatar, title: $title, desc: $desc, heatNum: $heatNum, labelId: $labelId, labelName: $labelName, labelNameIcon: $labelNameIcon, labelColor: $labelColor, voiceList: $voiceList, beautyUid: $beautyUid)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecRoomListImpl &&
            (identical(other.rid, rid) || other.rid == rid) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.danaId, danaId) || other.danaId == danaId) &&
            (identical(other.poster, poster) || other.poster == poster) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.desc, desc) || other.desc == desc) &&
            (identical(other.heatNum, heatNum) || other.heatNum == heatNum) &&
            (identical(other.labelId, labelId) || other.labelId == labelId) &&
            (identical(other.labelName, labelName) ||
                other.labelName == labelName) &&
            (identical(other.labelNameIcon, labelNameIcon) ||
                other.labelNameIcon == labelNameIcon) &&
            (identical(other.labelColor, labelColor) ||
                other.labelColor == labelColor) &&
            const DeepCollectionEquality()
                .equals(other._voiceList, _voiceList) &&
            (identical(other.beautyUid, beautyUid) ||
                other.beautyUid == beautyUid));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      rid,
      uid,
      danaId,
      poster,
      avatar,
      title,
      desc,
      heatNum,
      labelId,
      labelName,
      labelNameIcon,
      labelColor,
      const DeepCollectionEquality().hash(_voiceList),
      beautyUid);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RecRoomListImplCopyWith<_$RecRoomListImpl> get copyWith =>
      __$$RecRoomListImplCopyWithImpl<_$RecRoomListImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecRoomListImplToJson(
      this,
    );
  }
}

abstract class _RecRoomList implements RecRoomList {
  const factory _RecRoomList(
      {final String? rid,
      final String? uid,
      final String? danaId,
      final String? poster,
      final String? avatar,
      final String? title,
      final String? desc,
      final String? heatNum,
      final String? labelId,
      final String? labelName,
      final String? labelNameIcon,
      final String? labelColor,
      final List<dynamic>? voiceList,
      final String? beautyUid}) = _$RecRoomListImpl;

  factory _RecRoomList.fromJson(Map<String, dynamic> json) =
      _$RecRoomListImpl.fromJson;

  @override
  String? get rid;
  @override
  String? get uid;
  @override
  String? get danaId;
  @override
  String? get poster;
  @override
  String? get avatar;
  @override
  String? get title;
  @override
  String? get desc;
  @override
  String? get heatNum;
  @override
  String? get labelId;
  @override
  String? get labelName;
  @override
  String? get labelNameIcon;
  @override
  String? get labelColor;
  @override
  List<dynamic>? get voiceList;
  @override
  String? get beautyUid;
  @override
  @JsonKey(ignore: true)
  _$$RecRoomListImplCopyWith<_$RecRoomListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
