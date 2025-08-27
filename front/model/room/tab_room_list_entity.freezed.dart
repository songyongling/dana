// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tab_room_list_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TabRoomListEntity _$TabRoomListEntityFromJson(Map<String, dynamic> json) {
  return _TabRoomListEntity.fromJson(json);
}

/// @nodoc
mixin _$TabRoomListEntity {
  List<RoomList>? get roomList => throw _privateConstructorUsedError;
  String? get total => throw _privateConstructorUsedError;
  String? get totalPage => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TabRoomListEntityCopyWith<TabRoomListEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TabRoomListEntityCopyWith<$Res> {
  factory $TabRoomListEntityCopyWith(
          TabRoomListEntity value, $Res Function(TabRoomListEntity) then) =
      _$TabRoomListEntityCopyWithImpl<$Res, TabRoomListEntity>;
  @useResult
  $Res call({List<RoomList>? roomList, String? total, String? totalPage});
}

/// @nodoc
class _$TabRoomListEntityCopyWithImpl<$Res, $Val extends TabRoomListEntity>
    implements $TabRoomListEntityCopyWith<$Res> {
  _$TabRoomListEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? roomList = freezed,
    Object? total = freezed,
    Object? totalPage = freezed,
  }) {
    return _then(_value.copyWith(
      roomList: freezed == roomList
          ? _value.roomList
          : roomList // ignore: cast_nullable_to_non_nullable
              as List<RoomList>?,
      total: freezed == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as String?,
      totalPage: freezed == totalPage
          ? _value.totalPage
          : totalPage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TabRoomListEntityImplCopyWith<$Res>
    implements $TabRoomListEntityCopyWith<$Res> {
  factory _$$TabRoomListEntityImplCopyWith(_$TabRoomListEntityImpl value,
          $Res Function(_$TabRoomListEntityImpl) then) =
      __$$TabRoomListEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<RoomList>? roomList, String? total, String? totalPage});
}

/// @nodoc
class __$$TabRoomListEntityImplCopyWithImpl<$Res>
    extends _$TabRoomListEntityCopyWithImpl<$Res, _$TabRoomListEntityImpl>
    implements _$$TabRoomListEntityImplCopyWith<$Res> {
  __$$TabRoomListEntityImplCopyWithImpl(_$TabRoomListEntityImpl _value,
      $Res Function(_$TabRoomListEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? roomList = freezed,
    Object? total = freezed,
    Object? totalPage = freezed,
  }) {
    return _then(_$TabRoomListEntityImpl(
      roomList: freezed == roomList
          ? _value._roomList
          : roomList // ignore: cast_nullable_to_non_nullable
              as List<RoomList>?,
      total: freezed == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as String?,
      totalPage: freezed == totalPage
          ? _value.totalPage
          : totalPage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TabRoomListEntityImpl implements _TabRoomListEntity {
  const _$TabRoomListEntityImpl(
      {final List<RoomList>? roomList, this.total, this.totalPage})
      : _roomList = roomList;

  factory _$TabRoomListEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$TabRoomListEntityImplFromJson(json);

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
  final String? total;
  @override
  final String? totalPage;

  @override
  String toString() {
    return 'TabRoomListEntity(roomList: $roomList, total: $total, totalPage: $totalPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TabRoomListEntityImpl &&
            const DeepCollectionEquality().equals(other._roomList, _roomList) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.totalPage, totalPage) ||
                other.totalPage == totalPage));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_roomList), total, totalPage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TabRoomListEntityImplCopyWith<_$TabRoomListEntityImpl> get copyWith =>
      __$$TabRoomListEntityImplCopyWithImpl<_$TabRoomListEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TabRoomListEntityImplToJson(
      this,
    );
  }
}

abstract class _TabRoomListEntity implements TabRoomListEntity {
  const factory _TabRoomListEntity(
      {final List<RoomList>? roomList,
      final String? total,
      final String? totalPage}) = _$TabRoomListEntityImpl;

  factory _TabRoomListEntity.fromJson(Map<String, dynamic> json) =
      _$TabRoomListEntityImpl.fromJson;

  @override
  List<RoomList>? get roomList;
  @override
  String? get total;
  @override
  String? get totalPage;
  @override
  @JsonKey(ignore: true)
  _$$TabRoomListEntityImplCopyWith<_$TabRoomListEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RoomList _$RoomListFromJson(Map<String, dynamic> json) {
  return _RoomList.fromJson(json);
}

/// @nodoc
mixin _$RoomList {
  String? get rid => throw _privateConstructorUsedError;
  String? get danaId => throw _privateConstructorUsedError;
  String? get uid => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  String? get desc => throw _privateConstructorUsedError;
  String? get heatNum => throw _privateConstructorUsedError;
  String? get labelId => throw _privateConstructorUsedError;
  String? get labelName => throw _privateConstructorUsedError;
  String? get poster => throw _privateConstructorUsedError;
  String? get country => throw _privateConstructorUsedError;
  String? get labelColor => throw _privateConstructorUsedError;
  @JsonKey(name: 'red_envelope')
  String? get redEnvelope => throw _privateConstructorUsedError;
  String? get labelNameIcon => throw _privateConstructorUsedError;
  List<VoiceList>? get voiceList => throw _privateConstructorUsedError;
  @JsonKey(name: 'beauty_uid')
  String? get beautyUid => throw _privateConstructorUsedError;
  String? get boxUrl => throw _privateConstructorUsedError;
  int? get boxLv => throw _privateConstructorUsedError;
  double? get boxExpPercent => throw _privateConstructorUsedError;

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
      String? danaId,
      String? uid,
      String? avatar,
      String? title,
      String? desc,
      String? heatNum,
      String? labelId,
      String? labelName,
      String? poster,
      String? country,
      String? labelColor,
      @JsonKey(name: 'red_envelope') String? redEnvelope,
      String? labelNameIcon,
      List<VoiceList>? voiceList,
      @JsonKey(name: 'beauty_uid') String? beautyUid,
      String? boxUrl,
      int? boxLv,
      double? boxExpPercent});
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
    Object? danaId = freezed,
    Object? uid = freezed,
    Object? avatar = freezed,
    Object? title = freezed,
    Object? desc = freezed,
    Object? heatNum = freezed,
    Object? labelId = freezed,
    Object? labelName = freezed,
    Object? poster = freezed,
    Object? country = freezed,
    Object? labelColor = freezed,
    Object? redEnvelope = freezed,
    Object? labelNameIcon = freezed,
    Object? voiceList = freezed,
    Object? beautyUid = freezed,
    Object? boxUrl = freezed,
    Object? boxLv = freezed,
    Object? boxExpPercent = freezed,
  }) {
    return _then(_value.copyWith(
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
      danaId: freezed == danaId
          ? _value.danaId
          : danaId // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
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
      poster: freezed == poster
          ? _value.poster
          : poster // ignore: cast_nullable_to_non_nullable
              as String?,
      country: freezed == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      labelColor: freezed == labelColor
          ? _value.labelColor
          : labelColor // ignore: cast_nullable_to_non_nullable
              as String?,
      redEnvelope: freezed == redEnvelope
          ? _value.redEnvelope
          : redEnvelope // ignore: cast_nullable_to_non_nullable
              as String?,
      labelNameIcon: freezed == labelNameIcon
          ? _value.labelNameIcon
          : labelNameIcon // ignore: cast_nullable_to_non_nullable
              as String?,
      voiceList: freezed == voiceList
          ? _value.voiceList
          : voiceList // ignore: cast_nullable_to_non_nullable
              as List<VoiceList>?,
      beautyUid: freezed == beautyUid
          ? _value.beautyUid
          : beautyUid // ignore: cast_nullable_to_non_nullable
              as String?,
      boxUrl: freezed == boxUrl
          ? _value.boxUrl
          : boxUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      boxLv: freezed == boxLv
          ? _value.boxLv
          : boxLv // ignore: cast_nullable_to_non_nullable
              as int?,
      boxExpPercent: freezed == boxExpPercent
          ? _value.boxExpPercent
          : boxExpPercent // ignore: cast_nullable_to_non_nullable
              as double?,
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
      String? danaId,
      String? uid,
      String? avatar,
      String? title,
      String? desc,
      String? heatNum,
      String? labelId,
      String? labelName,
      String? poster,
      String? country,
      String? labelColor,
      @JsonKey(name: 'red_envelope') String? redEnvelope,
      String? labelNameIcon,
      List<VoiceList>? voiceList,
      @JsonKey(name: 'beauty_uid') String? beautyUid,
      String? boxUrl,
      int? boxLv,
      double? boxExpPercent});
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
    Object? danaId = freezed,
    Object? uid = freezed,
    Object? avatar = freezed,
    Object? title = freezed,
    Object? desc = freezed,
    Object? heatNum = freezed,
    Object? labelId = freezed,
    Object? labelName = freezed,
    Object? poster = freezed,
    Object? country = freezed,
    Object? labelColor = freezed,
    Object? redEnvelope = freezed,
    Object? labelNameIcon = freezed,
    Object? voiceList = freezed,
    Object? beautyUid = freezed,
    Object? boxUrl = freezed,
    Object? boxLv = freezed,
    Object? boxExpPercent = freezed,
  }) {
    return _then(_$RoomListImpl(
      rid: freezed == rid
          ? _value.rid
          : rid // ignore: cast_nullable_to_non_nullable
              as String?,
      danaId: freezed == danaId
          ? _value.danaId
          : danaId // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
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
      poster: freezed == poster
          ? _value.poster
          : poster // ignore: cast_nullable_to_non_nullable
              as String?,
      country: freezed == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      labelColor: freezed == labelColor
          ? _value.labelColor
          : labelColor // ignore: cast_nullable_to_non_nullable
              as String?,
      redEnvelope: freezed == redEnvelope
          ? _value.redEnvelope
          : redEnvelope // ignore: cast_nullable_to_non_nullable
              as String?,
      labelNameIcon: freezed == labelNameIcon
          ? _value.labelNameIcon
          : labelNameIcon // ignore: cast_nullable_to_non_nullable
              as String?,
      voiceList: freezed == voiceList
          ? _value._voiceList
          : voiceList // ignore: cast_nullable_to_non_nullable
              as List<VoiceList>?,
      beautyUid: freezed == beautyUid
          ? _value.beautyUid
          : beautyUid // ignore: cast_nullable_to_non_nullable
              as String?,
      boxUrl: freezed == boxUrl
          ? _value.boxUrl
          : boxUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      boxLv: freezed == boxLv
          ? _value.boxLv
          : boxLv // ignore: cast_nullable_to_non_nullable
              as int?,
      boxExpPercent: freezed == boxExpPercent
          ? _value.boxExpPercent
          : boxExpPercent // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomListImpl implements _RoomList {
  const _$RoomListImpl(
      {this.rid,
      this.danaId,
      this.uid,
      this.avatar,
      this.title,
      this.desc,
      this.heatNum,
      this.labelId,
      this.labelName,
      this.poster,
      this.country,
      this.labelColor,
      @JsonKey(name: 'red_envelope') this.redEnvelope,
      this.labelNameIcon,
      final List<VoiceList>? voiceList,
      @JsonKey(name: 'beauty_uid') this.beautyUid,
      this.boxUrl,
      this.boxLv,
      this.boxExpPercent})
      : _voiceList = voiceList;

  factory _$RoomListImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomListImplFromJson(json);

  @override
  final String? rid;
  @override
  final String? danaId;
  @override
  final String? uid;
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
  final String? poster;
  @override
  final String? country;
  @override
  final String? labelColor;
  @override
  @JsonKey(name: 'red_envelope')
  final String? redEnvelope;
  @override
  final String? labelNameIcon;
  final List<VoiceList>? _voiceList;
  @override
  List<VoiceList>? get voiceList {
    final value = _voiceList;
    if (value == null) return null;
    if (_voiceList is EqualUnmodifiableListView) return _voiceList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'beauty_uid')
  final String? beautyUid;
  @override
  final String? boxUrl;
  @override
  final int? boxLv;
  @override
  final double? boxExpPercent;

  @override
  String toString() {
    return 'RoomList(rid: $rid, danaId: $danaId, uid: $uid, avatar: $avatar, title: $title, desc: $desc, heatNum: $heatNum, labelId: $labelId, labelName: $labelName, poster: $poster, country: $country, labelColor: $labelColor, redEnvelope: $redEnvelope, labelNameIcon: $labelNameIcon, voiceList: $voiceList, beautyUid: $beautyUid, boxUrl: $boxUrl, boxLv: $boxLv, boxExpPercent: $boxExpPercent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomListImpl &&
            (identical(other.rid, rid) || other.rid == rid) &&
            (identical(other.danaId, danaId) || other.danaId == danaId) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.desc, desc) || other.desc == desc) &&
            (identical(other.heatNum, heatNum) || other.heatNum == heatNum) &&
            (identical(other.labelId, labelId) || other.labelId == labelId) &&
            (identical(other.labelName, labelName) ||
                other.labelName == labelName) &&
            (identical(other.poster, poster) || other.poster == poster) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.labelColor, labelColor) ||
                other.labelColor == labelColor) &&
            (identical(other.redEnvelope, redEnvelope) ||
                other.redEnvelope == redEnvelope) &&
            (identical(other.labelNameIcon, labelNameIcon) ||
                other.labelNameIcon == labelNameIcon) &&
            const DeepCollectionEquality()
                .equals(other._voiceList, _voiceList) &&
            (identical(other.beautyUid, beautyUid) ||
                other.beautyUid == beautyUid) &&
            (identical(other.boxUrl, boxUrl) || other.boxUrl == boxUrl) &&
            (identical(other.boxLv, boxLv) || other.boxLv == boxLv) &&
            (identical(other.boxExpPercent, boxExpPercent) ||
                other.boxExpPercent == boxExpPercent));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        rid,
        danaId,
        uid,
        avatar,
        title,
        desc,
        heatNum,
        labelId,
        labelName,
        poster,
        country,
        labelColor,
        redEnvelope,
        labelNameIcon,
        const DeepCollectionEquality().hash(_voiceList),
        beautyUid,
        boxUrl,
        boxLv,
        boxExpPercent
      ]);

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
      final String? danaId,
      final String? uid,
      final String? avatar,
      final String? title,
      final String? desc,
      final String? heatNum,
      final String? labelId,
      final String? labelName,
      final String? poster,
      final String? country,
      final String? labelColor,
      @JsonKey(name: 'red_envelope') final String? redEnvelope,
      final String? labelNameIcon,
      final List<VoiceList>? voiceList,
      @JsonKey(name: 'beauty_uid') final String? beautyUid,
      final String? boxUrl,
      final int? boxLv,
      final double? boxExpPercent}) = _$RoomListImpl;

  factory _RoomList.fromJson(Map<String, dynamic> json) =
      _$RoomListImpl.fromJson;

  @override
  String? get rid;
  @override
  String? get danaId;
  @override
  String? get uid;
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
  String? get poster;
  @override
  String? get country;
  @override
  String? get labelColor;
  @override
  @JsonKey(name: 'red_envelope')
  String? get redEnvelope;
  @override
  String? get labelNameIcon;
  @override
  List<VoiceList>? get voiceList;
  @override
  @JsonKey(name: 'beauty_uid')
  String? get beautyUid;
  @override
  String? get boxUrl;
  @override
  int? get boxLv;
  @override
  double? get boxExpPercent;
  @override
  @JsonKey(ignore: true)
  _$$RoomListImplCopyWith<_$RoomListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

VoiceList _$VoiceListFromJson(Map<String, dynamic> json) {
  return _VoiceList.fromJson(json);
}

/// @nodoc
mixin _$VoiceList {
  String? get uid => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $VoiceListCopyWith<VoiceList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VoiceListCopyWith<$Res> {
  factory $VoiceListCopyWith(VoiceList value, $Res Function(VoiceList) then) =
      _$VoiceListCopyWithImpl<$Res, VoiceList>;
  @useResult
  $Res call({String? uid, String? avatar});
}

/// @nodoc
class _$VoiceListCopyWithImpl<$Res, $Val extends VoiceList>
    implements $VoiceListCopyWith<$Res> {
  _$VoiceListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? avatar = freezed,
  }) {
    return _then(_value.copyWith(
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
abstract class _$$VoiceListImplCopyWith<$Res>
    implements $VoiceListCopyWith<$Res> {
  factory _$$VoiceListImplCopyWith(
          _$VoiceListImpl value, $Res Function(_$VoiceListImpl) then) =
      __$$VoiceListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? uid, String? avatar});
}

/// @nodoc
class __$$VoiceListImplCopyWithImpl<$Res>
    extends _$VoiceListCopyWithImpl<$Res, _$VoiceListImpl>
    implements _$$VoiceListImplCopyWith<$Res> {
  __$$VoiceListImplCopyWithImpl(
      _$VoiceListImpl _value, $Res Function(_$VoiceListImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = freezed,
    Object? avatar = freezed,
  }) {
    return _then(_$VoiceListImpl(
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
class _$VoiceListImpl implements _VoiceList {
  const _$VoiceListImpl({this.uid, this.avatar});

  factory _$VoiceListImpl.fromJson(Map<String, dynamic> json) =>
      _$$VoiceListImplFromJson(json);

  @override
  final String? uid;
  @override
  final String? avatar;

  @override
  String toString() {
    return 'VoiceList(uid: $uid, avatar: $avatar)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VoiceListImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.avatar, avatar) || other.avatar == avatar));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, uid, avatar);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VoiceListImplCopyWith<_$VoiceListImpl> get copyWith =>
      __$$VoiceListImplCopyWithImpl<_$VoiceListImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VoiceListImplToJson(
      this,
    );
  }
}

abstract class _VoiceList implements VoiceList {
  const factory _VoiceList({final String? uid, final String? avatar}) =
      _$VoiceListImpl;

  factory _VoiceList.fromJson(Map<String, dynamic> json) =
      _$VoiceListImpl.fromJson;

  @override
  String? get uid;
  @override
  String? get avatar;
  @override
  @JsonKey(ignore: true)
  _$$VoiceListImplCopyWith<_$VoiceListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
