import 'package:encounter/model/mine/medal_model.dart';

class RoomFansListEntity {
  RoomFansListEntity({
    this.total,
    this.data,
    this.page,
    this.lastPage,
    this.size,});

  RoomFansListEntity.fromJson(dynamic json) {
    total = json['total'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(RoomFansList.fromJson(v));
      });
    }
    page = json['page'];
    lastPage = json['lastPage'];
    size = json['size'];
  }
  String? total;
  List<RoomFansList>? data;
  String? page;
  String? lastPage;
  String? size;
}

class RoomFansList{
  RoomFansList({
    this.rid,
    this.uid,
    this.nickname,
    this.avatar,
    this.sex,
    this.nobleLevel,
    this.wealthLevel,
    this.charmLevel,
    this.country,
    this.countryCode,
    this.medals,
    this.titles,
    this.danaId});

  RoomFansList.fromJson(dynamic json) {
    uid = json['uid'];
    rid = json['rid'];
    danaId = json['danaId'];
    rid = json['rid'];
    nickname = json['nickname'];
    avatar = json['avatar'];
    sex = json['sex'];
    nobleLevel = json['nobleLevel'];
    wealthLevel = json['wealthLevel'];
    charmLevel = json['charmLevel'];
    country = json['country'];
    countryCode = json['countryCode'];
    danaId = json['danaId'];
    if (json['medals'] != null) {
      medals = [];
      json['medals'].forEach((v) {
        medals?.add(MedalModel.fromJson(v));
      });
    }
    if (json['titles'] != null) {
      titles = [];
      json['titles'].forEach((v) {
        titles?.add(MedalModel.fromJson(v));
      });
    }
  }
  String? rid;
  String? uid;
  String? nickname;
  String? avatar;
  Object? sex;
  int? nobleLevel;
  int? wealthLevel;
  int? charmLevel;
  String? country;
  String? countryCode;
  String? danaId;
  List<MedalModel>? medals;
  List<MedalModel>? titles;
}