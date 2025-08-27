
import 'package:encounter/model/mine/medal_model.dart';

/// data : [{"uid":"105","nickname":"Christopher jackson","headImg":"https://s1.tjyuxi.xyz/2023-08-18/16-103ht1692348059932094321.png","avatarFrame":"","sex":-1,"desc":"11111","type":0,"hiddenVisitor":0},{"uid":"104","nickname":"可耐的冬天","headImg":"https://s1.tjyuxi.xyz/2023-08-18/16-103ht1692348059932094321.png","avatarFrame":"","sex":1,"desc":"","type":3,"hiddenVisitor":0}]
/// lastPage : "20"
/// page : "1"

class RelationListEntity {
  RelationListEntity({
    this.data,
    this.lastPage,
    this.page,});

  RelationListEntity.fromJson(dynamic json) {
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Datum.fromJson(v));
      });
    }
    lastPage = json['lastPage'];
    page = json['page'];
  }
  List<Datum>? data;
  String? lastPage;
  String? page;
}

class Datum {
  Datum({
    this.uid,
    this.nickname,
    this.headImg,
    this.avatarFrame,
    this.sex,
    this.desc,
    this.type,
    this.hiddenVisitor,
    this.nobleLevel,
    this.wealthLevel,
    this.charmLevel,
    this.country,
    this.countryCode,
    this.danaId,
    this.avatar,
    this.visitorTime,
    this.medals,
    this.titles
  });

  Datum.fromJson(dynamic json) {
    uid = json['uid'];
    nickname = json['nickname'];
    headImg = json['headImg'];
    avatarFrame = json['avatarFrame'];
    sex = json['sex'];
    desc = json['desc'];
    type = json['type'];
    hiddenVisitor = json['hiddenVisitor'];
    nobleLevel = json['nobleLevel'];
    wealthLevel = json['wealthLevel'];
    charmLevel = json['charmLevel'];
    country = json['country'];
    countryCode = json['countryCode'];
    danaId = json['danaId'];
    avatar = json['avatar'];
    visitorTime = json['visitorTime'];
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
  String? uid;
  String? nickname;
  String? headImg;
  String? avatar;
  String? avatarFrame;
  num? sex;
  String? desc;
  num? type;
  num? hiddenVisitor;
  int? nobleLevel;
  int? wealthLevel;
  int? charmLevel;
  String? country;
  String? countryCode;
  String? danaId;
  int? visitorTime;
  List<MedalModel>? medals;
  List<MedalModel>? titles;
}