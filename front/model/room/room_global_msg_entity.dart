import 'in_room_entity.dart';

/// roomInfo : {"uid":"200000023","rid":"200000023","nickname":"愤怒的外套","avatar":"https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png","role":"0","check":0,"coinall":572471040,"coinrank":"38","beautyUid":null,"birthday":"","age":0,"sex":1,"headImg":"https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png","constellation":"","desc":"","coin":572471040,"diamond":5532094.0,"wealthLevel":38,"wealthThisLevelNum":1112695,"wealthNextLevelNum":1168500,"wealthThisLevelStartNum":998500,"charmLevel":0,"nobleLevel":null,"nobleLevelName":null,"mysteryMan":null,"listStealth":null,"fansNum":3,"followNum":0,"visitorNum":2,"userUsedAvatarFrame":null,"userUsedBubbledFrame":null,"userUsedCarFrame":"http://cos.partynow.chat/files/prod/2024-07-21/21-103ht1721569137736417007.svga","userUsedApproveBarFrame":null,"userUsedSoundWaveFrame":"http://cos.partynow.chat/files/dev/2024-07-23/17-103ht1721728787627647767.svga","userUsedTagFrame":null,"userUsedDesignationFrame":null,"avatarFrameDressConfigId":null,"bubbleDressConfigId":null,"carDressConfigId":30168,"approveBarDressConfigId":null,"soundWaveConfigId":134,"tagConfigId":null,"designationConfigId":null,"pure":0,"beautyAccountInfo":{"id":3,"beautyUid":"88888888","uid":"200000023","status":1,"effectiveTime":1721978361,"createdAt":1721891961,"updatedAt":1721891961,"wearStatus":2},"authType":null,"isGuildMember":0,"showRelationshipCard":null,"hiddenRelationship":null,"isBlack":null,"imgs":null,"imgsSmall":null,"tags":null,"affiliatedGuildName":null,"relationshipInfo":null,"giftHailTotalNum":null,"giftHailCompleteNum":null,"isConcern":null,"isNewBie":null}
/// userInfo : {"nickname":"愤怒的外套","avatar":"https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png","headImg":"https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png","sex":"1","desc":"","uid":"200000023"}
/// isFollow : "0"
/// background : "https://s1.tjyuxi.xyz/2024-03-04/11-103ht1709521924010669387.jpg"
/// soundList : [{"rid":"200000023","uid":"200000062","avatar":"https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png","nickname":"虔诚的金毛","sex":"1","volume":"0","seat":"88","rank":"0","avatarFrame":null,"soundWaveId":null,"wheatMsg":"","wheatImg":"https://s1.tjyuxi.xyz/dev/2023-11-29/17-103ht1701249711772920315.png"}]
/// chatMsgList : []
/// globalMsgList : []
/// headline : {}
/// topUser : []
/// hasPwd : "0"
/// role : "1"
/// p : "0"
/// isCloseChat : "1"
/// freeSeatSwitch : "1"
/// banUserSwitch : "2"
/// welcomeSwitch : "1"
/// tipContent : "网警提醒您：提倡绿色语音，严禁涉政、涉恐、涉黄、聚集闹事、返现等内容，平台将会24小时巡查。请勿参与直播间非官方奖励活动/游戏，切勿私下交易，以防受骗。"
/// forbidDurations : ["300","600","1800"]
/// redEnvelope : []
/// onlineUserNum : "5"
/// nobleUserNum : "0"
/// roomType : "1"
/// billboard : null
/// bossInfo : null
/// mcn : {"mcnId":null,"mcnName":null,"mcnCover":null,"presidentId":null,"presidentName":null,"presidentPic":null}

class RoomGlobalMsgEntity {
  RoomGlobalMsgEntity({
    this.replace,
    this.msgList,
    this.headline,
  });

  RoomGlobalMsgEntity.fromJson(dynamic json) {
    replace = json['replace'];

    if (json['msgList'] != null) {
      msgList = [];
      json['msgList'].forEach((v) {
        msgList?.add(GlobalMsgList.fromJson(v));
      });
    }
    headline =
    json['headline'] != null ? GlobalMsgList.fromJson(json['headline']) : null;
  }

  String? replace;
  List<GlobalMsgList>? msgList;
  GlobalMsgList? headline;

  RoomGlobalMsgEntity copyWith({
    List<GlobalMsgList>? msgList,
    GlobalMsgList? headline,
    String? replace,
  }) =>
      RoomGlobalMsgEntity(
        replace: replace ?? this.replace,
        msgList: msgList ?? this.msgList,
        headline: headline ?? this.headline,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['replace'] = replace;
    if (msgList != null) {
      map['msgList'] = msgList?.map((v) => v.toJson()).toList();
    }
    if (headline != null) {
      map['headline'] = headline?.toJson();
    }
    return map;
  }
}

