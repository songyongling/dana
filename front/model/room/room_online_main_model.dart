import 'package:encounter/model/mine/medal_model.dart';

class RoomOnlineMainModel {
  RoomOnlineMainModel({
      this.score, 
      this.num, 
      this.list,});

  RoomOnlineMainModel.fromJson(dynamic json) {
    score = json['score'];
    num = json['num'];
    if (json['list'] != null) {
      list = [];
      json['list'].forEach((v) {
        list?.add(RoomOnlineModel.fromJson(v));
      });
    }
  }
  String? score;
  dynamic num;
  List<RoomOnlineModel>? list;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['score'] = score;
    map['num'] = num;
    if (list != null) {
      map['list'] = list?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class RoomOnlineModel {
  RoomOnlineModel({
      this.uid, 
      this.danaId, 
      this.rid, 
      this.nickname, 
      this.title, 
      this.avatar, 
      this.status, 
      this.coinrank, 
      this.level, 
      this.beautyUid, 
      this.sex, 
      this.score, 
      this.nobleLevel, 
      this.headImgNormal, 
      this.headImg, 
      this.desc, 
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
      this.wealthLevel, 
      this.charmLevel, 
      this.country, 
      this.countryCode, 
      this.role,
      this.titles,
      this.medals,}) {
  }

  RoomOnlineModel.fromJson(dynamic json) {
    uid = json['uid'];
    danaId = json['danaId'];
    rid = json['rid'];
    nickname = json['nickname'];
    title = json['title'];
    avatar = json['avatar'];
    status = json['status'];
    coinrank = json['coinrank'];
    level = json['level'];
    beautyUid = json['beautyUid'];
    sex = json['sex'];
    score = json['score'];
    nobleLevel = json['nobleLevel'];
    headImgNormal = json['headImgNormal'];
    headImg = json['headImg'];
    desc = json['desc'];
    coin = json['coin'];
    diamond = json['diamond'];
    nextLevelNum = json['nextLevelNum'];
    avatarFrameDressConfigId = json['avatarFrameDressConfigId'];
    bubbleDressConfigId = json['bubbleDressConfigId'];
    thisLevelNum = json['thisLevelNum'];
    rankLevel = json['rankLevel'];
    avatarFrame = json['avatarFrame'];
    titleFrame = json['titleFrame'];
    userType = json['userType'];
    wealthLevel = json['wealthLevel'];
    charmLevel = json['charmLevel'];
    country = json['country'];
    countryCode = json['countryCode'];
    role = json['role'];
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
  String? danaId;
  String? rid;
  String? nickname;
  String? title;
  String? avatar;
  int? status;
  String? coinrank;
  dynamic level;
  dynamic beautyUid;
  int? sex;
  int? score;
  int? nobleLevel;
  dynamic headImgNormal;
  dynamic headImg;
  dynamic desc;
  dynamic coin;
  dynamic diamond;
  dynamic nextLevelNum;
  dynamic avatarFrameDressConfigId;
  dynamic bubbleDressConfigId;
  dynamic thisLevelNum;
  dynamic rankLevel;
  String? avatarFrame;
  String? titleFrame;
  dynamic userType;
  int? wealthLevel;
  int? charmLevel;
  String? country;
  String? countryCode;
  String? role;
  List<MedalModel>? medals;
  List<MedalModel>? titles;
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['uid'] = uid;
    map['danaId'] = danaId;
    map['rid'] = rid;
    map['nickname'] = nickname;
    map['title'] = title;
    map['avatar'] = avatar;
    map['status'] = status;
    map['coinrank'] = coinrank;
    map['level'] = level;
    map['beautyUid'] = beautyUid;
    map['sex'] = sex;
    map['score'] = score;
    map['nobleLevel'] = nobleLevel;
    map['headImgNormal'] = headImgNormal;
    map['headImg'] = headImg;
    map['desc'] = desc;
    map['coin'] = coin;
    map['diamond'] = diamond;
    map['nextLevelNum'] = nextLevelNum;
    map['avatarFrameDressConfigId'] = avatarFrameDressConfigId;
    map['bubbleDressConfigId'] = bubbleDressConfigId;
    map['thisLevelNum'] = thisLevelNum;
    map['rankLevel'] = rankLevel;
    map['avatarFrame'] = avatarFrame;
    map['titleFrame'] = titleFrame;
    map['userType'] = userType;
    map['wealthLevel'] = wealthLevel;
    map['charmLevel'] = charmLevel;
    map['country'] = country;
    map['countryCode'] = countryCode;
    map['role'] = role;
    if (medals != null) {
      map['medals'] = medals?.map((v) => v.toJson()).toList();
    }
    if (titles != null) {
      map['titles'] = medals?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}
