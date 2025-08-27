// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_personal_data_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomPersonalDataEntityImpl _$$RoomPersonalDataEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$RoomPersonalDataEntityImpl(
      uid: json['uid'] as String?,
      nickname: json['nickname'] as String?,
      headImg: json['head_img'] as String?,
      sex: json['sex'] as String?,
      rid: json['rid'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      desc: json['desc'] as String?,
      coinrank: json['coinrank'] as String?,
      rankLevel: json['rank_level'] as String?,
      age: json['age'] as String?,
      userType: json['userType'] as String?,
      giftWall: json['giftWall'] == null
          ? null
          : GiftWall.fromJson(json['giftWall'] as Map<String, dynamic>),
      isBlack: json['isBlack'] as String?,
      isConcern: json['isConcern'] as String?,
      avatarFrame: json['avatarFrame'] as String?,
      titleFrame: json['titleFrame'] as String?,
      beautyAccountInfo: json['beauty_account_info'] == null
          ? null
          : BeautyAccountInfo.fromJson(
              json['beauty_account_info'] as Map<String, dynamic>),
      nobleLevel: json['noble_level'] as String?,
      relationInfo: json['relationship_info'] == null
          ? null
          : RelationInfo.fromJson(
              json['relationship_info'] as Map<String, dynamic>),
      showRCard: json['show_relationship_card'] as String?,
      hiddenRelation: json['hidden_relationship'] as String?,
      isOfficial: json['is_official_account'] as String?,
      unionName: json['affiliated_guild_name'] as String?,
      giftExhibitionTotalNum: json['gift_hail_total_num'] as String?,
      giftExhibitionLightNum: json['gift_hail_complete_num'] as String?,
    );

Map<String, dynamic> _$$RoomPersonalDataEntityImplToJson(
        _$RoomPersonalDataEntityImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'nickname': instance.nickname,
      'head_img': instance.headImg,
      'sex': instance.sex,
      'rid': instance.rid,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'desc': instance.desc,
      'coinrank': instance.coinrank,
      'rank_level': instance.rankLevel,
      'age': instance.age,
      'userType': instance.userType,
      'giftWall': instance.giftWall,
      'isBlack': instance.isBlack,
      'isConcern': instance.isConcern,
      'avatarFrame': instance.avatarFrame,
      'titleFrame': instance.titleFrame,
      'beauty_account_info': instance.beautyAccountInfo,
      'noble_level': instance.nobleLevel,
      'relationship_info': instance.relationInfo,
      'show_relationship_card': instance.showRCard,
      'hidden_relationship': instance.hiddenRelation,
      'is_official_account': instance.isOfficial,
      'affiliated_guild_name': instance.unionName,
      'gift_hail_total_num': instance.giftExhibitionTotalNum,
      'gift_hail_complete_num': instance.giftExhibitionLightNum,
    };

_$BeautyAccountInfoImpl _$$BeautyAccountInfoImplFromJson(
        Map<String, dynamic> json) =>
    _$BeautyAccountInfoImpl(
      id: json['id'] as String?,
      beautyUid: json['beauty_uid'] as String?,
      uid: json['uid'] as String?,
      status: json['status'] as String?,
      effectiveTime: json['effective_time'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      wearStatus: json['wear_status'] as String?,
    );

Map<String, dynamic> _$$BeautyAccountInfoImplToJson(
        _$BeautyAccountInfoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'beauty_uid': instance.beautyUid,
      'uid': instance.uid,
      'status': instance.status,
      'effective_time': instance.effectiveTime,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'wear_status': instance.wearStatus,
    };

_$GiftWallImpl _$$GiftWallImplFromJson(Map<String, dynamic> json) =>
    _$GiftWallImpl(
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => ListElement.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: json['total'] as String?,
      light: json['light'] as String?,
    );

Map<String, dynamic> _$$GiftWallImplToJson(_$GiftWallImpl instance) =>
    <String, dynamic>{
      'list': instance.list,
      'total': instance.total,
      'light': instance.light,
    };

_$ListElementImpl _$$ListElementImplFromJson(Map<String, dynamic> json) =>
    _$ListElementImpl(
      giftId: json['gift_id'] as String?,
      title: json['title'] as String?,
      price: json['price'] as String?,
      spic: json['spic'] as String?,
      light: json['light'] as String?,
      num: json['num'] as String?,
    );

Map<String, dynamic> _$$ListElementImplToJson(_$ListElementImpl instance) =>
    <String, dynamic>{
      'gift_id': instance.giftId,
      'title': instance.title,
      'price': instance.price,
      'spic': instance.spic,
      'light': instance.light,
      'num': instance.num,
    };

_$RelationInfoImpl _$$RelationInfoImplFromJson(Map<String, dynamic> json) =>
    _$RelationInfoImpl(
      uid: json['uid'] as String?,
      nickname: json['nickname'] as String?,
      headImg: json['head_img'] as String?,
      sex: json['sex'] as String?,
      desc: json['desc'] as String?,
      intimacy: json['intimacy'] as String?,
      level: json['level'] as String?,
      type: json['type'] as String?,
      typeFormat: json['type_format'] as String?,
      nextIntimacy: json['next_intimacy'] as String?,
      diffIntimacy: json['diff_intimacy'] as String?,
    );

Map<String, dynamic> _$$RelationInfoImplToJson(_$RelationInfoImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'nickname': instance.nickname,
      'head_img': instance.headImg,
      'sex': instance.sex,
      'desc': instance.desc,
      'intimacy': instance.intimacy,
      'level': instance.level,
      'type': instance.type,
      'type_format': instance.typeFormat,
      'next_intimacy': instance.nextIntimacy,
      'diff_intimacy': instance.diffIntimacy,
    };
