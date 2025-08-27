// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contract_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ContractListEntityImpl _$$ContractListEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$ContractListEntityImpl(
      oppositeLists: (json['opposite_lists'] as List<dynamic>?)
          ?.map((e) => OppositeList.fromJson(e as Map<String, dynamic>))
          .toList(),
      userInfo: json['user_info'] == null
          ? null
          : UserInfo.fromJson(json['user_info'] as Map<String, dynamic>),
      unbindCoin: json['unbind_coin'] as String?,
      maxSeat: json['max_seat'] as String?,
      bindNum: json['bind_num'] as String?,
      relationshipDesc: json['relationship_desc'] as String?,
      lockNum: json['lock_num'] as String?,
    );

Map<String, dynamic> _$$ContractListEntityImplToJson(
        _$ContractListEntityImpl instance) =>
    <String, dynamic>{
      'opposite_lists': instance.oppositeLists,
      'user_info': instance.userInfo,
      'unbind_coin': instance.unbindCoin,
      'max_seat': instance.maxSeat,
      'bind_num': instance.bindNum,
      'relationship_desc': instance.relationshipDesc,
      'lock_num': instance.lockNum,
    };

_$OppositeListImpl _$$OppositeListImplFromJson(Map<String, dynamic> json) =>
    _$OppositeListImpl(
      uid: json['uid'] as String?,
      nickname: json['nickname'] as String?,
      headImg: json['head_img'] as String?,
      sex: json['sex'] as String?,
      desc: json['desc'] as String?,
      level: json['level'] as String?,
      type: json['type'] as String?,
      typeFormat: json['type_format'] as String?,
      intimacy: json['intimacy'] as String?,
      nextIntimacy: json['next_intimacy'] as String?,
      diffIntimacy: json['diff_intimacy'] as String?,
    );

Map<String, dynamic> _$$OppositeListImplToJson(_$OppositeListImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'nickname': instance.nickname,
      'head_img': instance.headImg,
      'sex': instance.sex,
      'desc': instance.desc,
      'level': instance.level,
      'type': instance.type,
      'type_format': instance.typeFormat,
      'intimacy': instance.intimacy,
      'next_intimacy': instance.nextIntimacy,
      'diff_intimacy': instance.diffIntimacy,
    };

_$UserInfoImpl _$$UserInfoImplFromJson(Map<String, dynamic> json) =>
    _$UserInfoImpl(
      uid: json['uid'] as String?,
      nickname: json['nickname'] as String?,
      sex: json['sex'] as String?,
      desc: json['desc'] as String?,
      headImg: json['head_img'] as String?,
      showRCard: json['show_relationship_card'] as String?,
      hiddenRelation: json['hidden_relationship'] as String?,
    );

Map<String, dynamic> _$$UserInfoImplToJson(_$UserInfoImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'nickname': instance.nickname,
      'sex': instance.sex,
      'desc': instance.desc,
      'head_img': instance.headImg,
      'show_relationship_card': instance.showRCard,
      'hidden_relationship': instance.hiddenRelation,
    };
