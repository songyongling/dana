import 'package:encounter/model/mine/medal_model.dart';

import 'beauty_account_info.dart';

/// uid : "105"
/// nickname : ""
/// avatar : "https://s1.tjyuxi.xyz/dev/2024-05-21/10-103ht1716259277996278165.webp"
/// status : 1
/// coinall : 471586
/// coinrank : "39"
/// level : null
/// beautyUid : null
/// age : null
/// sex : 1
/// score : null
/// nobleLevel : null
/// integral : null
/// headImgNormal : "https://s1.tjyuxi.xyz/2023-08-18/16-103ht1692348048890571773.png"
/// headImg : "https://s1.tjyuxi.xyz/2023-08-18/16-103ht1692348048890571773.png?x-oss-process=image/resize,w_240,h_240"
/// desc : ""
/// coin : 1000
/// diamond : 1000.0
/// nextLevelNum : 521400
/// avatarFrameDressConfigId : 20
/// bubbleDressConfigId : 26
/// thisLevelNum : 471586
/// rankLevel : 0
/// avatarFrame : ""
/// titleFrame : ""
/// userType : null
/// fansNum : 0
/// followNum : 0
/// visitorNum : 0
/// pure : 0
/// payUrl : "http://dev-pay.internal.tjyuxi.xyz"
/// constellation : null
/// beautyAccountInfo : {"id":1,"beautyUid":"33333","uid":"105","status":1,"effectiveTime":1716960622,"createdAt":1714368622,"updatedAt":1714368622,"wearStatus":2}
/// authType : null
/// isGuildMember : 1
/// isOfficialAccount : null
/// nobleLevelEndTime : null
/// realNameType : 1
/// showRelationshipCard : null
/// hiddenRelationship : null
/// luckyCoin : 1
/// authenticationType : 2
/// inRuid : null
/// userStatus : null
/// isBlack : null
/// isConcern : null
/// imgs : null
/// imgsSmall : null
/// tags : null
/// poster : null
/// affiliatedGuildName : null
/// isNewBie : 0

class UserInfoData {
  UserInfoData({
    this.uid,
    this.danaId,
    this.nickname,
    this.userName,
    this.avatar,
    this.coinall,
    this.coinrank,
    this.beautyUid,
    this.age,
    this.sex,
    this.nobleLevel,
    this.nobleLevelName,
    this.headImg,
    this.desc,
    this.diamond,
    this.fansNum,
    this.followNum,
    this.visitorNum,
    this.friendNum,
    this.beautyAccountInfo,
    this.isGuildMember,
    this.birthday,
    this.isNewBie,
    this.wealthLevel,
    this.wealthThisLevelNum,
    this.wealthThisLevelStartNum,
    this.wealthNextLevelNum,
    this.charmLevel,
    this.mysteryMan,
    this.listStealth,
    this.joinGuild,
    this.avatarFrameDressConfigId,
    this.bubbleDressConfigId,
    this.carDressConfigId,
    this.userUsedAvatarFrame,
    this.userUsedAvatarFrameMp4,
    this.userUsedDesignationFrame,
    this.isProxyUser,
    this.country,
    this.vipEndTime,
    this.countryCode,
    this.medals,
    this.titles
  });

  UserInfoData.fromJson(dynamic json) {
    uid = json['uid'];
    countryCode = json['countryCode'];
    vipEndTime = json['vipEndTime'];
    userName = json['userName'];
    country = json['country'];
    danaId = json['danaId'];
    nickname = json['nickname'];
    avatar = json['avatar'];
    coinall = json['coinall'];
    coinrank = json['coinrank'];
    beautyUid = json['beautyUid'];
    age = json['age'];
    sex = json['sex'];
    nobleLevel = json['nobleLevel'];
    nobleLevelName = json['nobleLevelName'];
    wealthLevel = json['wealthLevel'];
    wealthThisLevelNum=json['wealthThisLevelNum'];
    wealthThisLevelStartNum=json['wealthThisLevelStartNum'];
    wealthNextLevelNum = json['wealthNextLevelNum'];
    charmLevel = json['charmLevel'];
    mysteryMan = json['mysteryMan'];
    listStealth = json['listStealth'];
    headImg = json['headImg'];
    desc = json['desc'];
    diamond = json['diamond'];
    fansNum = json['fansNum'];
    followNum = json['followNum'];
    friendNum = json['friendNum'];
    visitorNum = json['visitorNum'];
    joinGuild = json['joinGuild'];
    beautyAccountInfo = json['beautyAccountInfo'] != null
        ? BeautyAccountInfo.fromJson(json['beautyAccountInfo'])
        : null;
    isGuildMember = json['isGuildMember'];
    birthday = json['birthday'];
    isNewBie = json['isNewBie'];
    avatarFrameDressConfigId = json['avatarFrameDressConfigId'];
    bubbleDressConfigId = json['bubbleDressConfigId'];
    carDressConfigId = json['carDressConfigId'];
    userUsedAvatarFrame = json['userUsedAvatarFrame'];
    userUsedAvatarFrameMp4 = json['userUsedAvatarFrameMp4'];
    if((userUsedAvatarFrameMp4 ?? "").isNotEmpty){
      userUsedAvatarFrame = userUsedAvatarFrameMp4;
    }
    userUsedDesignationFrame = json['userUsedDesignationFrame'];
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

  String? danaId;
  String? uid;
  String? nickname;
  String? userName;
  String? avatar;
  dynamic beautyUid;
  dynamic age;
  num? sex;

  dynamic birthday;
  String? headImg;
  String? desc;

  num? coinall;
  num? diamond;
  num? fansNum;
  num? followNum;
  num? friendNum;
  num? visitorNum;
  bool? joinGuild;
  String? coinrank;
  num? nobleLevel;
  String? nobleLevelName;
  num? wealthLevel;
  num? wealthThisLevelNum;
  num? wealthThisLevelStartNum;
  num? wealthNextLevelNum;
  num? charmLevel;
  num? mysteryMan;
  num? listStealth;

  BeautyAccountInfo? beautyAccountInfo;
  num? isGuildMember;
  num? isNewBie;
  int? avatarFrameDressConfigId;
  int? bubbleDressConfigId;
  int? carDressConfigId;
  String? userUsedAvatarFrame;
  String? userUsedDesignationFrame;
  String? userUsedAvatarFrameMp4;
  bool? isProxyUser;
  String? country;
  String? countryCode;
  int? vipEndTime;
  List<MedalModel>? medals;
  List<MedalModel>? titles;
  UserInfoData copyWith({
    bool? isProxyUser,
    String? uid,
    int? vipEndTime,
    String? country,
    String? dataId,
    String? nickname,
    String? avatar,
    num? status,
    num? coinall,
    String? coinrank,
    dynamic level,
    dynamic beautyUid,
    dynamic age,
    num? sex,
    dynamic score,
    num? nobleLevel,
    String? nobleLevelName,
    num? wealthLevel,
    num? wealthThisLevelNum,
    num? wealthThisLevelStartNum,
    num? wealthNextLevelNum,
    num? charmLevel,
    num? mysteryMan,
    num? listStealth,
    dynamic integral,
    String? headImgNormal,
    String? headImg,
    String? desc,
    num? coin,
    num? diamond,
    num? rankLevel,
    String? avatarFrame,
    num? fansNum,
    num? followNum,
    num? visitorNum,
    num? friendNum,
    bool? joinGuild,
    num? pure,
    BeautyAccountInfo? beautyAccountInfo,
    dynamic authType,
    num? isGuildMember,
    dynamic isBlack,
    dynamic imgs,
    dynamic tags,
    dynamic birthday,
    num? isNewBie,
    int? avatarFrameDressConfigId,
    int? bubbleDressConfigId,
    int? carDressConfigId,
    String? userUsedAvatarFrame,
    String? userUsedDesignationFrame,
    String? userUsedAvatarFrameMp4,
    String? countryCode,
    List<MedalModel>? medals,
    List<MedalModel>? titles
  }) =>
      UserInfoData(
        uid: uid ?? this.uid,
        medals: medals ?? this.medals,
        titles: titles ?? this.titles,
        countryCode: countryCode ?? this.countryCode,
        vipEndTime: vipEndTime ?? this.vipEndTime,
        country: country ?? this.country,
        danaId: danaId ?? this.danaId,
        nickname: nickname ?? this.nickname,
        userName: userName ?? this.userName,
        avatar: avatar ?? this.avatar,
        coinall: coinall ?? this.coinall,
        coinrank: coinrank ?? this.coinrank,
        beautyUid: beautyUid ?? this.beautyUid,
        age: age ?? this.age,
        sex: sex ?? this.sex,
        nobleLevel: nobleLevel ?? this.nobleLevel,
        nobleLevelName: nobleLevelName ?? this.nobleLevelName,
        wealthLevel: wealthLevel ?? this.wealthLevel,
        wealthThisLevelNum: wealthThisLevelNum ?? this.wealthThisLevelNum,
        wealthThisLevelStartNum: wealthThisLevelStartNum ?? this.wealthThisLevelStartNum,
        wealthNextLevelNum: wealthNextLevelNum ?? this.wealthNextLevelNum,
        charmLevel: charmLevel ?? this.charmLevel,
        mysteryMan: mysteryMan ?? this.mysteryMan,
        listStealth: listStealth ?? this.listStealth,
        headImg: headImg ?? this.headImg,
        desc: desc ?? this.desc,
        joinGuild:  joinGuild ?? this. joinGuild,
        diamond: diamond ?? this.diamond,
        fansNum: fansNum ?? this.fansNum,
        followNum: followNum ?? this.followNum,
        friendNum: friendNum ?? this.friendNum,
        visitorNum: visitorNum ?? this.visitorNum,
        beautyAccountInfo: beautyAccountInfo ?? this.beautyAccountInfo,
        isGuildMember: isGuildMember ?? this.isGuildMember,
        birthday: birthday ?? this.birthday,
        isNewBie:isNewBie??this.isNewBie,
        avatarFrameDressConfigId: avatarFrameDressConfigId ?? this.avatarFrameDressConfigId,
        bubbleDressConfigId: bubbleDressConfigId ?? this.bubbleDressConfigId,
        carDressConfigId: carDressConfigId ?? this.carDressConfigId,
        userUsedAvatarFrame:userUsedAvatarFrame??this.userUsedAvatarFrame,
        userUsedDesignationFrame:userUsedDesignationFrame ?? this.userUsedDesignationFrame,
        isProxyUser: isProxyUser ?? this.isProxyUser ?? false,
        userUsedAvatarFrameMp4:userUsedAvatarFrameMp4??this.userUsedAvatarFrameMp4,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['uid'] = uid;
    map['danaId'] = danaId;
    map['nickname'] = nickname;
    map['userName'] = userName;
    map['avatar'] = avatar;
    map['coinall'] = coinall;
    map['coinrank'] = coinrank;
    map['beautyUid'] = beautyUid;
    map['age'] = age;
    map['sex'] = sex;
    map['nobleLevel'] = nobleLevel;
    map['nobleLevelName'] = nobleLevelName;
    map['wealthLevel'] = wealthLevel;
    map['wealthThisLevelNum'] = wealthThisLevelNum;
    map['wealthThisLevelStartNum'] = wealthThisLevelStartNum;
    map['wealthNextLevelNum'] = wealthNextLevelNum;
    map['charmLevel'] = charmLevel;
    map['mysteryMan'] = mysteryMan;
    map['listStealth'] = listStealth;
    map['headImg'] = headImg;
    map['country'] = country;
    map['joinGuild'] = joinGuild;
    map['desc'] = desc;
    map['diamond'] = diamond;
    map['fansNum'] = fansNum;
    map['followNum'] = followNum;
    map['friendNum'] = friendNum;
    map['visitorNum'] = visitorNum;
    if (beautyAccountInfo != null) {
      map['beautyAccountInfo'] = beautyAccountInfo?.toJson();
    }
    map['isGuildMember'] = isGuildMember;
    map['birthday'] = birthday;
    map['vipEndTime'] = vipEndTime;
    map['isNewBie'] = isNewBie;
    map['avatarFrameDressConfigId'] = avatarFrameDressConfigId;
    map['bubbleDressConfigId'] = bubbleDressConfigId;
    map['carDressConfigId'] = carDressConfigId;
    map['userUsedAvatarFrame'] = userUsedAvatarFrame;
    map['userUsedDesignationFrame'] = userUsedDesignationFrame;
    map['userUsedAvatarFrameMp4'] = userUsedAvatarFrameMp4;
    return map;
  }
}
