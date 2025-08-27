// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recommend_room_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RecommendRoomEntity _$RecommendRoomEntityFromJson(Map<String, dynamic> json) {
  return _RecommendRoomEntity.fromJson(json);
}

/// @nodoc
mixin _$RecommendRoomEntity {
  List<RoomList>? get roomList => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RecommendRoomEntityCopyWith<RecommendRoomEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecommendRoomEntityCopyWith<$Res> {
  factory $RecommendRoomEntityCopyWith(
          RecommendRoomEntity value, $Res Function(RecommendRoomEntity) then) =
      _$RecommendRoomEntityCopyWithImpl<$Res, RecommendRoomEntity>;
  @useResult
  $Res call({List<RoomList>? roomList});
}

/// @nodoc
class _$RecommendRoomEntityCopyWithImpl<$Res, $Val extends RecommendRoomEntity>
    implements $RecommendRoomEntityCopyWith<$Res> {
  _$RecommendRoomEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? roomList = freezed,
  }) {
    return _then(_value.copyWith(
      roomList: freezed == roomList
          ? _value.roomList
          : roomList // ignore: cast_nullable_to_non_nullable
              as List<RoomList>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RecommendRoomEntityImplCopyWith<$Res>
    implements $RecommendRoomEntityCopyWith<$Res> {
  factory _$$RecommendRoomEntityImplCopyWith(_$RecommendRoomEntityImpl value,
          $Res Function(_$RecommendRoomEntityImpl) then) =
      __$$RecommendRoomEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<RoomList>? roomList});
}

/// @nodoc
class __$$RecommendRoomEntityImplCopyWithImpl<$Res>
    extends _$RecommendRoomEntityCopyWithImpl<$Res, _$RecommendRoomEntityImpl>
    implements _$$RecommendRoomEntityImplCopyWith<$Res> {
  __$$RecommendRoomEntityImplCopyWithImpl(_$RecommendRoomEntityImpl _value,
      $Res Function(_$RecommendRoomEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? roomList = freezed,
  }) {
    return _then(_$RecommendRoomEntityImpl(
      roomList: freezed == roomList
          ? _value._roomList
          : roomList // ignore: cast_nullable_to_non_nullable
              as List<RoomList>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RecommendRoomEntityImpl implements _RecommendRoomEntity {
  const _$RecommendRoomEntityImpl({final List<RoomList>? roomList})
      : _roomList = roomList;

  factory _$RecommendRoomEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecommendRoomEntityImplFromJson(json);

  final List<RoomList>? _roomList;
  @override
  List<RoomList>? get roomList {
    final value = _roomList;
    if (value == null) return null;
    if (_roomList is EqualUnmodifiableListView) return _roomList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'RecommendRoomEntity(roomList: $roomList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecommendRoomEntityImpl &&
            const DeepCollectionEquality().equals(other._roomList, _roomList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_roomList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RecommendRoomEntityImplCopyWith<_$RecommendRoomEntityImpl> get copyWith =>
      __$$RecommendRoomEntityImplCopyWithImpl<_$RecommendRoomEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecommendRoomEntityImplToJson(
      this,
    );
  }
}

abstract class _RecommendRoomEntity implements RecommendRoomEntity {
  const factory _RecommendRoomEntity({final List<RoomList>? roomList}) =
      _$RecommendRoomEntityImpl;

  factory _RecommendRoomEntity.fromJson(Map<String, dynamic> json) =
      _$RecommendRoomEntityImpl.fromJson;

  @override
  List<RoomList>? get roomList;
  @override
  @JsonKey(ignore: true)
  _$$RecommendRoomEntityImplCopyWith<_$RecommendRoomEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RoomList _$RoomListFromJson(Map<String, dynamic> json) {
  return _RoomList.fromJson(json);
}

/// @nodoc
mixin _$RoomList {
  String? get rid => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;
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
  String? get topTm => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoomListCopyWith<RoomList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomListCopyWith<$Res> {
  factory $RoomListCopyWith(RoomList value, $Res Function(RoomList) then) =
      _$RoomListCopyWithImpl<$Res, RoomList>;
  @useResult
  $Res call(
      {String? rid,
      String? uid,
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
      String? topTm});
}

/// @nodoc
class _$RoomListCopyWithImpl<$Res, $Val extends RoomList>
    implements $RoomListCopyWith<$Res> {
  _$RoomListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rid = freezed,
    Object? uid = freezed,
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
    Object? topTm = freezed,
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
      topTm: freezed == topTm
          ? _value.topTm
          : topTm // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoomListImplCopyWith<$Res>
    implements $RoomListCopyWith<$Res> {
  factory _$$RoomListImplCopyWith(
          _$RoomListImpl value, $Res Function(_$RoomListImpl) then) =
      __$$RoomListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? rid,
      String? uid,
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
      String? topTm});
}

/// @nodoc
class __$$RoomListImplCopyWithImpl<$Res>
    extends _$RoomListCopyWithImpl<$Res, _$RoomListImpl>
    implements _$$RoomListImplCopyWith<$Res> {
  __$$RoomListImplCopyWithImpl(
      _$RoomListImpl _value, $Res Function(_$RoomListImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rid = freezed,
    Object? uid = freezed,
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
    Object? topTm = freezed,
  }) {
    return _then(_$RoomListImpl(
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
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
      topTm: freezed == topTm
          ? _value.topTm
          : topTm // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomListImpl implements _RoomList {
  const _$RoomListImpl(
      {this.rid,
      this.uid,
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
      this.topTm})
      : _voiceList = voiceList;

  factory _$RoomListImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomListImplFromJson(json);

  @override
  final String? rid;
  @override
  final String? uid;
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
  final String? topTm;

  @override
  String toString() {
    return 'RoomList(rid: $rid, uid: $uid, poster: $poster, avatar: $avatar, title: $title, desc: $desc, heatNum: $heatNum, labelId: $labelId, labelName: $labelName, labelNameIcon: $labelNameIcon, labelColor: $labelColor, voiceList: $voiceList, topTm: $topTm)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomListImpl &&
            (identical(other.rid, rid) || other.rid == rid) &&
            (identical(other.uid, uid) || other.uid == uid) &&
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
            (identical(other.topTm, topTm) || other.topTm == topTm));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      rid,
      uid,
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
      topTm);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomListImplCopyWith<_$RoomListImpl> get copyWith =>
      __$$RoomListImplCopyWithImpl<_$RoomListImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomListImplToJson(
      this,
    );
  }
}

abstract class _RoomList implements RoomList {
  const factory _RoomList(
      {final String? rid,
      final String? uid,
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
      final String? topTm}) = _$RoomListImpl;

  factory _RoomList.fromJson(Map<String, dynamic> json) =
      _$RoomListImpl.fromJson;

  @override
  String? get rid;
  @override
  String? get uid;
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
  String? get topTm;
  @override
  @JsonKey(ignore: true)
  _$$RoomListImplCopyWith<_$RoomListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
