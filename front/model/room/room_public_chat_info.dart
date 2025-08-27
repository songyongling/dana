import 'package:encounter/model/mine/medal_model.dart';

/// msg : ""
/// vap : "{\"msg1\":null,\"alias1\":\"无心的皮带\",\"himg1\":\"https://s1.tjyuxi.xyz/2023-08-18/16-103ht1692348045034588924.png\",\"level1\":\"https://partynow.oss-cn-hongkong.aliyuncs.com/config/wealth_level/1.png\"}"
/// limitLevel : "-1"
/// prop : []
/// finfo : {"uid":"200000064","avatar":"https://s1.tjyuxi.xyz/2023-08-18/16-103ht1692348045034588924.png","wealthLevel":1,"charmLevel":1,"nobleLevel":1,"nickname":"无心的皮带","isNewBie":null,"role":"1","prop":[],"msg":null}

class RoomPublicChatInfo {
  RoomPublicChatInfo(
      {this.uid,
      this.nickname,
      this.avatar,
      this.wealthLevel,
      this.charmLevel,
      this.nobleLevel,
      this.isNewBie,
      this.role,
      this.prop,
      this.msgUser,
      this.msgUserId,
      this.avatarFrameDressConfigId,
      this.bubbleDressConfigId,
      this.carDressConfigId,
      this.medals,
      this.medalTitles,
      this.titles});

  RoomPublicChatInfo.fromJson(dynamic json) {
    uid = json['uid'];
    nickname = json['nickname'];
    avatar = json['avatar'];
    wealthLevel = json['wealthLevel'];
    charmLevel = json['charmLevel'];
    nobleLevel = json['nobleLevel'];
    isNewBie = json['isNewBie'];
    role = json['role'];
    if (json['prop'] != null) {
      prop = [];
      json['prop'].forEach((v) {
        prop?.add(v);
      });
    }
    if (json['titles'] != null) {
      titles = [];
      json['titles'].forEach((v) {
        titles?.add(v);
      });
    }
    if (json['medals'] != null) {
      medals = [];
      json['medals'].forEach((v) {
        medals?.add(MedalModel.fromJson(v));
      });
    }
    if (json['medalTitles'] != null) {
      medalTitles = [];
      json['medalTitles'].forEach((v) {
        medalTitles?.add(MedalModel.fromJson(v));
      });
    }
    avatarFrameDressConfigId = json['avatarFrameDressConfigId'];
    bubbleDressConfigId = json['bubbleDressConfigId'];
    carDressConfigId = json['carDressConfigId'];
    msgUser = json['msgUser'];
    msgUserId = json['msgUserId'];
  }

  String? msgUser;
  String? msgUserId;
  String? uid;
  String? nickname;
  String? avatar;
  num? wealthLevel;
  num? charmLevel;
  num? nobleLevel;
  num? isNewBie;
  String? role;
  List<String>? prop;
  int? avatarFrameDressConfigId;
  int? bubbleDressConfigId;
  int? carDressConfigId;
  List<String>? titles;
  List<MedalModel>? medals;
  List<MedalModel>? medalTitles;
}
