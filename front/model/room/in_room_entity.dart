import 'package:encounter/model/room/room_live_config_model.dart';
import 'package:encounter/model/room/room_seat_manager_entity.dart';
import 'package:encounter/utils/print_utils.dart';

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

class InRoomEntity {
  InRoomEntity({
    this.roomInfo,
    this.userInfo,
    this.isFollow,
    this.background,
    this.soundList,
    this.chatMsgList,
    this.globalMsgList,
    this.headline,
    this.topUser,
    this.hasPwd,
    this.role,
    this.p,
    this.isCloseChat,
    this.freeSeatSwitch,
    this.banUserSwitch,
    this.welcomeSwitch,
    this.tipContent,
    this.forbidDurations,
    this.onlineUserNum,
    this.nobleUserNum,
    this.roomType,
    this.billboard,
    this.bossInfo,
    this.mcn,
    this.roomLive,
    this.propAry,
    this.seatLayoutSwitch,
    this.roomRewardSwitch,
    this.wheatBlockade
  });

  ///是房主或管理员
  bool isManager(){
    return role == "2" || role == "9" || role == "3";
  }

  ///是房主
  bool isAdmin(){
    return role == "9";
  }

  ///superAdmin
  bool isSuperAdmin(){
    return role == "3";
  }

  bool isNormalManager(){
    return role == "2";
  }

  bool showReward(){
    return roomRewardSwitch == "1" && (role == "3" || (role == "9" && roomInfo?.isGuildMaster == 1));
  }

  InRoomEntity.fromJson(dynamic json) {
    roomInfo =
        json['roomInfo'] != null ? RoomInfo.fromJson(json['roomInfo']) : null;
    userInfo =
        json['userInfo'] != null ? UserInfo.fromJson(json['userInfo']) : null;
    isFollow = json['isFollow'];
    background = json['background'];
    if (json['soundList'] != null) {
      soundList = [];
      json['soundList'].forEach((v) {
        soundList?.add(SoundList.fromJson(v));
      });
    }
    if (json['chatMsgList'] != null) {
      chatMsgList = [];
      json['chatMsgList'].forEach((v) {
        chatMsgList?.add(ChatMsgList.fromJson(v));
      });
    }
    if (json['globalMsgList'] != null) {
      globalMsgList = [];
      json['globalMsgList'].forEach((v) {
        globalMsgList?.add(GlobalMsgList.fromJson(v));
      });
    }
    headline = json['headline'] != null
        ? GlobalMsgList.fromJson(json['headline'])
        : null;
    if (json['topUser'] != null) {
      topUser = [];
      json['topUser'].forEach((v) {
        topUser?.add(TopUser.fromJson(v));
      });
    }
    hasPwd = json['hasPwd'];
    role = json['role'];
    p = json['p'];
    isCloseChat = json['isCloseChat'];
    freeSeatSwitch = json['freeSeatSwitch'];
    banUserSwitch = json['banUserSwitch'];
    welcomeSwitch = json['welcomeSwitch'];
    tipContent = json['tipContent'];
    forbidDurations = json['forbidDurations'] != null
        ? json['forbidDurations'].cast<String>()
        : [];
    onlineUserNum = json['onlineUserNum'];
    nobleUserNum = json['nobleUserNum'];
    roomType = json['roomType'];
    billboard =
    json['billboard'] != null ? Billboard.fromJson(json['billboard']) : null;
    bossInfo =
        json['bossInfo'] != null ? BossInfo.fromJson(json['bossInfo']) : null;
    mcn = json['mcn'] != null ? Mcn.fromJson(json['mcn']) : null;

    roomLive = json['roomLive'] != null ? RoomLiveConfigModel.fromJson(json['roomLive']) : null;
    if(json['propAry'] != null){
      propAry = json['propAry'];
    }
    seatLayoutSwitch = json['seatLayoutSwitch'];
    roomRewardSwitch = json['roomRewardSwitch'];
    if(json['wheatBlockade'] is List){
      List js = json['wheatBlockade'];
      wheatBlockade = RoomSeatManagerEntity.fromJson({"list":js});
    }
  }

  RoomInfo? roomInfo;
  UserInfo? userInfo;
  RoomLiveConfigModel? roomLive;
  String? isFollow;
  String? background;
  List<SoundList>? soundList;
  List<ChatMsgList>? chatMsgList;
  List<GlobalMsgList>? globalMsgList;
  GlobalMsgList? headline;
  List<TopUser>? topUser;
  String? hasPwd;
  String? role;
  String? p;
  ///1是打开状态 2是关闭状态
  String? isCloseChat;
  String? freeSeatSwitch;
  String? banUserSwitch;
  String? welcomeSwitch;
  String? tipContent;
  List<String>? forbidDurations;
  String? onlineUserNum;
  String? nobleUserNum;
  String? roomType;
  Billboard? billboard;
  BossInfo? bossInfo;
  Mcn? mcn;
  List<dynamic>? propAry;
  String? seatLayoutSwitch;
  String? roomRewardSwitch;
  RoomSeatManagerEntity? wheatBlockade;

  InRoomEntity copyWith({
    RoomInfo? roomInfo,
    UserInfo? userInfo,
    String? isFollow,
    String? background,
    List<SoundList>? soundList,
    List<ChatMsgList>? chatMsgList,
    List<GlobalMsgList>? globalMsgList,
    GlobalMsgList? headline,
    List<TopUser>? topUser,
    String? hasPwd,
    String? role,
    String? p,
    String? isCloseChat,
    String? freeSeatSwitch,
    String? banUserSwitch,
    String? welcomeSwitch,
    String? tipContent,
    List<String>? forbidDurations,
    List<dynamic>? redEnvelope,
    String? onlineUserNum,
    String? nobleUserNum,
    String? roomType,
    Billboard? billboard,
    BossInfo? bossInfo,
    Mcn? mcn,
    String? seatLayoutSwitch,
    String? roomRewardSwitch,
    RoomLiveConfigModel? roomLive,
    List<dynamic>? propAry,
    RoomSeatManagerEntity? wheatBlockade
  }) =>
      InRoomEntity(
        wheatBlockade: wheatBlockade ?? this.wheatBlockade,
        propAry: propAry ?? this.propAry,
        seatLayoutSwitch: seatLayoutSwitch ?? this.seatLayoutSwitch,
        roomLive: roomLive ?? this.roomLive,
        roomInfo: roomInfo ?? this.roomInfo,
        userInfo: userInfo ?? this.userInfo,
        isFollow: isFollow ?? this.isFollow,
        background: background ?? this.background,
        soundList: soundList ?? this.soundList,
        chatMsgList: chatMsgList ?? this.chatMsgList,
        globalMsgList: globalMsgList ?? this.globalMsgList,
        headline: headline ?? this.headline,
        topUser: topUser ?? this.topUser,
        hasPwd: hasPwd ?? this.hasPwd,
        role: role ?? this.role,
        p: p ?? this.p,
        isCloseChat: isCloseChat ?? this.isCloseChat,
        freeSeatSwitch: freeSeatSwitch ?? this.freeSeatSwitch,
        banUserSwitch: banUserSwitch ?? this.banUserSwitch,
        welcomeSwitch: welcomeSwitch ?? this.welcomeSwitch,
        tipContent: tipContent ?? this.tipContent,
        forbidDurations: forbidDurations ?? this.forbidDurations,
        onlineUserNum: onlineUserNum ?? this.onlineUserNum,
        nobleUserNum: nobleUserNum ?? this.nobleUserNum,
        roomType: roomType ?? this.roomType,
        billboard: billboard ?? this.billboard,
        bossInfo: bossInfo ?? this.bossInfo,
        mcn: mcn ?? this.mcn,
        roomRewardSwitch: roomRewardSwitch ?? this.roomRewardSwitch,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (roomInfo != null) {
      map['roomInfo'] = roomInfo?.toJson();
    }
    if (roomLive != null) {
      map['roomLive'] = roomLive?.toJson();
    }
    if (userInfo != null) {
      map['userInfo'] = userInfo?.toJson();
    }
    map['isFollow'] = isFollow;
    map['background'] = background;
    if (soundList != null) {
      map['soundList'] = soundList?.map((v) => v.toJson()).toList();
    }
    if (chatMsgList != null) {
      map['chatMsgList'] = chatMsgList?.map((v) => v.toJson()).toList();
    }
    if (globalMsgList != null) {
      map['globalMsgList'] = globalMsgList?.map((v) => v.toJson()).toList();
    }
    if (headline != null) {
      map['headline'] = headline?.toJson();
    }
    if (topUser != null) {
      map['topUser'] = topUser?.map((v) => v.toJson()).toList();
    }
    map['hasPwd'] = hasPwd;
    map['role'] = role;
    map['p'] = p;
    map['isCloseChat'] = isCloseChat;
    map['freeSeatSwitch'] = freeSeatSwitch;
    map['banUserSwitch'] = banUserSwitch;
    map['welcomeSwitch'] = welcomeSwitch;
    map['tipContent'] = tipContent;
    map['forbidDurations'] = forbidDurations;
    map['onlineUserNum'] = onlineUserNum;
    map['nobleUserNum'] = nobleUserNum;
    map['roomType'] = roomType;
    if (billboard != null) {
      map['billboard'] = billboard?.toJson();
    }
    if (bossInfo != null) {
      map['bossInfo'] = bossInfo?.toJson();
    }
    if (mcn != null) {
      map['mcn'] = mcn?.toJson();
    }
    return map;
  }
}


class Billboard {
  Billboard({
    this.fromUserInfo,
    this.oppositeUserInfo,
    this.type,
    this.typeFormat,
  });

  Billboard.fromJson(dynamic json) {
    fromUserInfo = json['fromUserInfo'];
    oppositeUserInfo = json['oppositeUserInfo'];
    type = json['type'];
    typeFormat = json['typeFormat'];
  }

  UserInfo? fromUserInfo;
  UserInfo? oppositeUserInfo;
  String? type;
  String? typeFormat;

  Billboard copyWith({
    UserInfo? fromUserInfo,
    UserInfo? oppositeUserInfo,
    String? type,
    String? typeFormat,
  }) =>
      Billboard(
        fromUserInfo: fromUserInfo ?? this.fromUserInfo,
        oppositeUserInfo: oppositeUserInfo ?? this.oppositeUserInfo,
        type: type ?? this.type,
        typeFormat: typeFormat ?? this.typeFormat,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['fromUserInfo'] = fromUserInfo;
    map['oppositeUserInfo'] = oppositeUserInfo;
    map['type'] = type;
    map['typeFormat'] = typeFormat;
    return map;
  }
}

class BossInfo {
  BossInfo({
    this.uid,
    this.avatar,
    this.nickname,
    this.coinrank,
    this.sex,
    this.gap,
    this.rank,
    this.nobleLevel,
  });

  BossInfo.fromJson(dynamic json) {
    uid = json['uid'];
    coinrank = json['coinrank'];
    nickname = json['nickname'];
    avatar = json['avatar'];
    sex = json['sex'];
    gap = json['gap'];
    rank = json['rank'];
    nobleLevel = json['nobleLevel'];
  }

  String? uid;
  String? avatar;
  String? nickname;
  String? coinrank;
  String? sex;
  String? gap;
  String? rank;
  String? nobleLevel;

  BossInfo copyWith({
    String? uid,
    String? avatar,
    String? nickname,
    String? coinrank,
    String? sex,
    String? gap,
    String? rank,
    String? nobleLevel,
  }) =>
      BossInfo(
        uid: uid ?? this.uid,
        coinrank: coinrank ?? this.coinrank,
        nickname: nickname ?? this.nickname,
        avatar: avatar ?? this.avatar,
        sex: sex ?? this.sex,
        gap: gap ?? this.gap,
        rank: rank ?? this.rank,
        nobleLevel: nobleLevel ?? this.nobleLevel,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['uid'] = uid;
    map['coinrank'] = coinrank;
    map['nickname'] = nickname;
    map['avatar'] = avatar;
    map['sex'] = sex;
    map['gap'] = gap;
    map['rank'] = rank;
    map['nobleLevel'] = nobleLevel;
    return map;
  }
}

class ChatMsgList {
  ChatMsgList({this.typeId, this.data});

  ChatMsgList.fromJson(dynamic json) {
    typeId = json['typeId'];
    data = json['data'];
  }

  String? typeId;
  dynamic data;

  ChatMsgList copyWith({
    String? typeId,
    dynamic data,
  }) =>
      ChatMsgList(
        typeId: typeId ?? this.typeId,
        data: data ?? this.data,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['typeId'] = typeId;
    map['data'] = data;
    return map;
  }
}

class GlobalMsgList {
  GlobalMsgList({
    this.tm,
    this.headlineId,
    this.msg,
    this.coin,
    this.uid,
    this.coinrank,
    this.nickname,
    this.avatar,
    this.countdown,
    this.liveUid,
  });

  GlobalMsgList.fromJson(dynamic json) {
    tm = json['tm'];
    headlineId = json['headlineId'];
    msg = json['msg'];
    coin = json['coin'];
    uid = json['uid'];
    coinrank = json['coinrank'];
    nickname = json['nickname'];
    avatar = json['avatar'];
    countdown = json['countdown'];
    liveUid = json['liveUid'];
  }

  String? tm;
  String? headlineId;
  String? msg;
  String? coin;
  String? uid;
  String? coinrank;
  String? nickname;
  String? avatar;
  String? countdown;
  String? liveUid;

  GlobalMsgList copyWith({
    String? tm,
    String? headlineId,
    String? msg,
    String? coin,
    String? uid,
    String? coinrank,
    String? nickname,
    String? avatar,
    String? countdown,
    String? liveUid,
  }) =>
      GlobalMsgList(
        tm: tm ?? this.tm,
        headlineId: headlineId ?? this.headlineId,
        msg: msg ?? this.msg,
        coin: coin ?? this.coin,
        uid: uid ?? this.uid,
        coinrank: coinrank ?? this.coinrank,
        nickname: nickname ?? this.nickname,
        avatar: avatar ?? this.avatar,
        countdown: countdown ?? this.countdown,
        liveUid: liveUid ?? this.liveUid,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['tm'] = tm;
    map['headlineId'] = headlineId;
    map['msg'] = msg;
    map['coin'] = coin;
    map['uid'] = uid;
    map['coinrank'] = coinrank;
    map['nickname'] = nickname;
    map['avatar'] = avatar;
    map['countdown'] = countdown;
    map['liveUid'] = liveUid;
    return map;
  }
}

class TopUser {
  TopUser({
    this.pic,
  });

  TopUser.fromJson(dynamic json) {
    pic = json['pic'];
  }

  String? pic;

  TopUser copyWith({
    String? pic,
  }) =>
      TopUser(
        pic: pic ?? this.pic,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['pic'] = pic;
    return map;
  }
}

/// mcnId : null
/// mcnName : null
/// mcnCover : null
/// presidentId : null
/// presidentName : null
/// presidentPic : null

class Mcn {
  Mcn({
    this.mcnId,
    this.mcnName,
    this.mcnCover,
    this.presidentId,
    this.presidentName,
    this.presidentPic,
  });

  Mcn.fromJson(dynamic json) {
    mcnId = json['mcnId'];
    mcnName = json['mcnName'];
    mcnCover = json['mcnCover'];
    presidentId = json['presidentId'];
    presidentName = json['presidentName'];
    presidentPic = json['presidentPic'];
  }

  dynamic mcnId;
  dynamic mcnName;
  dynamic mcnCover;
  dynamic presidentId;
  dynamic presidentName;
  dynamic presidentPic;

  Mcn copyWith({
    dynamic mcnId,
    dynamic mcnName,
    dynamic mcnCover,
    dynamic presidentId,
    dynamic presidentName,
    dynamic presidentPic,
  }) =>
      Mcn(
        mcnId: mcnId ?? this.mcnId,
        mcnName: mcnName ?? this.mcnName,
        mcnCover: mcnCover ?? this.mcnCover,
        presidentId: presidentId ?? this.presidentId,
        presidentName: presidentName ?? this.presidentName,
        presidentPic: presidentPic ?? this.presidentPic,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['mcnId'] = mcnId;
    map['mcnName'] = mcnName;
    map['mcnCover'] = mcnCover;
    map['presidentId'] = presidentId;
    map['presidentName'] = presidentName;
    map['presidentPic'] = presidentPic;
    return map;
  }
}

/// rid : "200000023"
/// uid : "200000062"
/// avatar : "https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png"
/// nickname : "虔诚的金毛"
/// sex : "1"
/// volume : "0"
/// seat : "88"
/// rank : "0"
/// avatarFrame : null
/// soundWaveId : null
/// wheatMsg : ""
/// wheatImg : "https://s1.tjyuxi.xyz/dev/2023-11-29/17-103ht1701249711772920315.png"

class SoundList {
  SoundList({
    this.rid,
    this.uid,
    this.avatar,
    this.nickname,
    this.sex,
    this.volume,
    this.seat,
    this.rank,
    this.role,
    this.avatarFrame,
    this.soundWaveId,
    this.wheatMsg,
    this.wheatImg,
    this.nobleLevel,
  });

  SoundList.fromJson(dynamic json) {
    rid = json['rid'];
    nobleLevel = json['nobleLevel'];
    uid = json['uid'];
    avatar = json['avatar'];
    nickname = json['nickname'];
    sex = json['sex'];
    volume = json['volume'] is String? json['volume'] : "${json['volume']}";
    seat = json['seat'] is String? json['seat'] : "${json['seat']}";
    rank = json['rank'];
    avatarFrame = json['avatarFrame'];
    if(json['mp4Url']!=null && (json['mp4Url'] ?? "").isNotEmpty){
      avatarFrame = json['mp4Url'];
    }
    soundWaveId = json['soundWaveId'];
    wheatMsg = json['wheatMsg'];
    wheatImg = json['wheatImg'];

    wheatImg = json['wheatImg'];

    role = json['role'] is String ? json['role'] : "${json['role']}";
  }

  String? rid;
  String? uid;
  String? avatar;
  String? nickname;
  String? sex;
  String? volume;
  String? seat;
  String? role;
  String? rank;
  num? nobleLevel;
  dynamic avatarFrame;
  dynamic soundWaveId;
  String? wheatMsg;
  String? wheatImg;

  SoundList copyWith({
    String? rid,
    num? nobleLevel,
    String? uid,
    String? avatar,
    String? nickname,
    String? sex,
    String? volume,
    String? seat,
    String? rank,
    String? role,
    dynamic avatarFrame,
    dynamic soundWaveId,
    String? wheatMsg,
    String? wheatImg,
  }) =>
      SoundList(
        rid: rid ?? this.rid,
        nobleLevel: nobleLevel ?? this.nobleLevel,
        uid: uid ?? this.uid,
        avatar: avatar ?? this.avatar,
        nickname: nickname ?? this.nickname,
        sex: sex ?? this.sex,
        volume: volume ?? this.volume,
        seat: seat ?? this.seat,
        rank: rank ?? this.rank,
        avatarFrame: avatarFrame ?? this.avatarFrame,
        soundWaveId: soundWaveId ?? this.soundWaveId,
        wheatMsg: wheatMsg ?? this.wheatMsg,
        wheatImg: wheatImg ?? this.wheatImg,
        role: role ?? this.role,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['rid'] = rid;
    map['nobleLevel'] = nobleLevel;
    map['role'] = role;
    map['uid'] = uid;
    map['avatar'] = avatar;
    map['nickname'] = nickname;
    map['sex'] = sex;
    map['volume'] = volume;
    map['seat'] = seat;
    map['rank'] = rank;
    map['avatarFrame'] = avatarFrame;
    map['soundWaveId'] = soundWaveId;
    map['wheatMsg'] = wheatMsg;
    map['wheatImg'] = wheatImg;
    return map;
  }
}

/// nickname : "愤怒的外套"
/// avatar : "https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png"
/// headImg : "https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png"
/// sex : "1"
/// desc : ""
/// uid : "200000023"

class UserInfo {
  UserInfo({
    this.nickname,
    this.avatar,
    this.headImg,
    this.sex,
    this.desc,
    this.uid,
    this.danaId,
  });

  UserInfo.fromJson(dynamic json) {
    nickname = json['nickname'];
    avatar = json['avatar'];
    headImg = json['headImg'];
    sex = json['sex'];
    desc = json['desc'];
    uid = json['uid'];
    danaId = json["danaId"];
  }

  String? nickname;
  String? avatar;
  String? headImg;
  String? sex;
  String? desc;
  String? uid;
  String? danaId;

  UserInfo copyWith({
    String? nickname,
    String? avatar,
    String? headImg,
    String? sex,
    String? desc,
    String? uid,
    String? dataId,
  }) =>
      UserInfo(
        nickname: nickname ?? this.nickname,
        avatar: avatar ?? this.avatar,
        headImg: headImg ?? this.headImg,
        sex: sex ?? this.sex,
        desc: desc ?? this.desc,
        uid: uid ?? this.uid,
        danaId: danaId ?? this.danaId,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['nickname'] = nickname;
    map['avatar'] = avatar;
    map['headImg'] = headImg;
    map['sex'] = sex;
    map['desc'] = desc;
    map['uid'] = uid;
    map['danaId'] = danaId;
    return map;
  }
}

/// uid : "200000023"
/// rid : "200000023"
/// nickname : "愤怒的外套"
/// avatar : "https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png"
/// role : "0"
/// check : 0
/// coinall : 572471040
/// coinrank : "38"
/// beautyUid : null
/// birthday : ""
/// age : 0
/// sex : 1
/// headImg : "https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png"
/// constellation : ""
/// desc : ""
/// coin : 572471040
/// diamond : 5532094.0
/// wealthLevel : 38
/// wealthThisLevelNum : 1112695
/// wealthNextLevelNum : 1168500
/// wealthThisLevelStartNum : 998500
/// charmLevel : 0
/// nobleLevel : null
/// nobleLevelName : null
/// mysteryMan : null
/// listStealth : null
/// fansNum : 3
/// followNum : 0
/// visitorNum : 2
/// userUsedAvatarFrame : null
/// userUsedBubbledFrame : null
/// userUsedCarFrame : "http://cos.partynow.chat/files/prod/2024-07-21/21-103ht1721569137736417007.svga"
/// userUsedApproveBarFrame : null
/// userUsedSoundWaveFrame : "http://cos.partynow.chat/files/dev/2024-07-23/17-103ht1721728787627647767.svga"
/// userUsedTagFrame : null
/// userUsedDesignationFrame : null
/// avatarFrameDressConfigId : null
/// bubbleDressConfigId : null
/// carDressConfigId : 30168
/// approveBarDressConfigId : null
/// soundWaveConfigId : 134
/// tagConfigId : null
/// designationConfigId : null
/// pure : 0
/// beautyAccountInfo : {"id":3,"beautyUid":"88888888","uid":"200000023","status":1,"effectiveTime":1721978361,"createdAt":1721891961,"updatedAt":1721891961,"wearStatus":2}
/// authType : null
/// isGuildMember : 0
/// showRelationshipCard : null
/// hiddenRelationship : null
/// isBlack : null
/// imgs : null
/// imgsSmall : null
/// tags : null
/// affiliatedGuildName : null
/// relationshipInfo : null
/// giftHailTotalNum : null
/// giftHailCompleteNum : null
/// isConcern : null
/// isNewBie : null

class RoomInfo {
  RoomInfo({
    this.uid,
    this.danaId,
    this.rid,
    this.nickname,
    this.avatar,
    this.role,
    this.check,
    this.coinall,
    this.coinrank,
    this.beautyUid,
    this.birthday,
    this.age,
    this.sex,
    this.headImg,
    this.constellation,
    this.desc,
    this.coin,
    this.diamond,
    this.wealthLevel,
    this.wealthThisLevelNum,
    this.wealthNextLevelNum,
    this.wealthThisLevelStartNum,
    this.charmLevel,
    this.nobleLevel,
    this.nobleLevelName,
    this.mysteryMan,
    this.listStealth,
    this.fansNum,
    this.followNum,
    this.visitorNum,
    this.userUsedAvatarFrame,
    this.userUsedBubbledFrame,
    this.userUsedCarFrame,
    this.userUsedApproveBarFrame,
    this.userUsedSoundWaveFrame,
    this.userUsedTagFrame,
    this.userUsedDesignationFrame,
    this.avatarFrameDressConfigId,
    this.bubbleDressConfigId,
    this.carDressConfigId,
    this.approveBarDressConfigId,
    this.soundWaveConfigId,
    this.tagConfigId,
    this.designationConfigId,
    this.pure,
    this.beautyAccountInfo,
    this.authType,
    this.isGuildMember,
    this.showRelationshipCard,
    this.hiddenRelationship,
    this.isBlack,
    this.imgs,
    this.imgsSmall,
    this.tags,
    this.affiliatedGuildName,
    this.relationshipInfo,
    this.giftHailTotalNum,
    this.giftHailCompleteNum,
    this.isConcern,
    this.isNewBie,
    this.isGuildMaster
  });

  RoomInfo.fromJson(dynamic json) {
    uid = json['uid'];
    isGuildMaster = json['isGuildMaster'];
    rid = json['rid'];
    danaId = json["danaId"];
    nickname = json['nickname'];
    avatar = json['avatar'];
    role = json['role'];
    check = json['check'];
    coinall = json['coinall'];
    coinrank = json['coinrank'];
    beautyUid = json['beautyUid'];
    birthday = json['birthday'];
    age = json['age'];
    sex = json['sex'];
    headImg = json['headImg'];
    constellation = json['constellation'];
    desc = json['desc'];
    coin = json['coin'];
    diamond = json['diamond'];
    wealthLevel = json['wealthLevel'];
    wealthThisLevelNum = json['wealthThisLevelNum'];
    wealthNextLevelNum = json['wealthNextLevelNum'];
    wealthThisLevelStartNum = json['wealthThisLevelStartNum'];
    charmLevel = json['charmLevel'];
    nobleLevel = json['nobleLevel'];
    nobleLevelName = json['nobleLevelName'];
    mysteryMan = json['mysteryMan'];
    listStealth = json['listStealth'];
    fansNum = json['fansNum'];
    followNum = json['followNum'];
    visitorNum = json['visitorNum'];
    userUsedAvatarFrame = json['userUsedAvatarFrame'];
    if(json['userUsedAvatarFrameMp4']!=null && (json['userUsedAvatarFrameMp4'] ?? "").isNotEmpty){
      userUsedAvatarFrame = json['userUsedAvatarFrameMp4'];
    }
    userUsedBubbledFrame = json['userUsedBubbledFrame'];
    userUsedCarFrame = json['userUsedCarFrame'];
    userUsedApproveBarFrame = json['userUsedApproveBarFrame'];
    userUsedSoundWaveFrame = json['userUsedSoundWaveFrame'];
    userUsedTagFrame = json['userUsedTagFrame'];
    userUsedDesignationFrame = json['userUsedDesignationFrame'];
    avatarFrameDressConfigId = json['avatarFrameDressConfigId'];
    bubbleDressConfigId = json['bubbleDressConfigId'];
    carDressConfigId = json['carDressConfigId'];
    approveBarDressConfigId = json['approveBarDressConfigId'];
    soundWaveConfigId = json['soundWaveConfigId'];
    tagConfigId = json['tagConfigId'];
    designationConfigId = json['designationConfigId'];
    pure = json['pure'];
    beautyAccountInfo = json['beautyAccountInfo'] != null
        ? BeautyAccountInfo.fromJson(json['beautyAccountInfo'])
        : null;
    authType = json['authType'];
    isGuildMember = json['isGuildMember'];
    showRelationshipCard = json['showRelationshipCard'];
    hiddenRelationship = json['hiddenRelationship'];
    isBlack = json['isBlack'];
    imgs = json['imgs'];
    imgsSmall = json['imgsSmall'];
    tags = json['tags'];
    affiliatedGuildName = json['affiliatedGuildName'];
    relationshipInfo = json['relationshipInfo'];
    giftHailTotalNum = json['giftHailTotalNum'];
    giftHailCompleteNum = json['giftHailCompleteNum'];
    isConcern = json['isConcern'];
    isNewBie = json['isNewBie'];
  }

  String? uid;
  String? danaId;
  String? rid;
  String? nickname;
  String? avatar;
  String? role;
  num? check;
  num? isGuildMaster;
  num? coinall;
  String? coinrank;
  dynamic beautyUid;
  String? birthday;
  num? age;
  num? sex;
  String? headImg;
  String? constellation;
  String? desc;
  num? coin;
  num? diamond;
  num? wealthLevel;
  num? wealthThisLevelNum;
  num? wealthNextLevelNum;
  num? wealthThisLevelStartNum;
  num? charmLevel;
  dynamic nobleLevel;
  dynamic nobleLevelName;
  dynamic mysteryMan;
  dynamic listStealth;
  num? fansNum;
  num? followNum;
  num? visitorNum;
  dynamic userUsedAvatarFrame;
  dynamic userUsedBubbledFrame;
  String? userUsedCarFrame;
  dynamic userUsedApproveBarFrame;
  String? userUsedSoundWaveFrame;
  dynamic userUsedTagFrame;
  dynamic userUsedDesignationFrame;
  dynamic avatarFrameDressConfigId;
  dynamic bubbleDressConfigId;
  num? carDressConfigId;
  dynamic approveBarDressConfigId;
  num? soundWaveConfigId;
  dynamic tagConfigId;
  dynamic designationConfigId;
  num? pure;
  BeautyAccountInfo? beautyAccountInfo;
  dynamic authType;
  num? isGuildMember;
  dynamic showRelationshipCard;
  dynamic hiddenRelationship;
  dynamic isBlack;
  dynamic imgs;
  dynamic imgsSmall;
  dynamic tags;
  dynamic affiliatedGuildName;
  dynamic relationshipInfo;
  dynamic giftHailTotalNum;
  dynamic giftHailCompleteNum;
  dynamic isConcern;
  dynamic isNewBie;

  RoomInfo copyWith({
    String? uid,
    String? danaId,
    String? rid,
    String? nickname,
    String? avatar,
    String? role,
    num? check,
    num? coinall,
    num? isGuildMaster,
    String? coinrank,
    dynamic beautyUid,
    String? birthday,
    num? age,
    num? sex,
    String? headImg,
    String? constellation,
    String? desc,
    num? coin,
    num? diamond,
    num? wealthLevel,
    num? wealthThisLevelNum,
    num? wealthNextLevelNum,
    num? wealthThisLevelStartNum,
    num? charmLevel,
    dynamic nobleLevel,
    dynamic nobleLevelName,
    dynamic mysteryMan,
    dynamic listStealth,
    num? fansNum,
    num? followNum,
    num? visitorNum,
    dynamic userUsedAvatarFrame,
    dynamic userUsedBubbledFrame,
    String? userUsedCarFrame,
    dynamic userUsedApproveBarFrame,
    String? userUsedSoundWaveFrame,
    dynamic userUsedTagFrame,
    dynamic userUsedDesignationFrame,
    dynamic avatarFrameDressConfigId,
    dynamic bubbleDressConfigId,
    num? carDressConfigId,
    dynamic approveBarDressConfigId,
    num? soundWaveConfigId,
    dynamic tagConfigId,
    dynamic designationConfigId,
    num? pure,
    BeautyAccountInfo? beautyAccountInfo,
    dynamic authType,
    num? isGuildMember,
    dynamic showRelationshipCard,
    dynamic hiddenRelationship,
    dynamic isBlack,
    dynamic imgs,
    dynamic imgsSmall,
    dynamic tags,
    dynamic affiliatedGuildName,
    dynamic relationshipInfo,
    dynamic giftHailTotalNum,
    dynamic giftHailCompleteNum,
    dynamic isConcern,
    dynamic isNewBie,
  }) =>
      RoomInfo(
        uid: uid ?? this.uid,
        isGuildMaster: isGuildMaster ?? this.isGuildMaster,
        danaId: danaId ?? this.danaId,
        rid: rid ?? this.rid,
        nickname: nickname ?? this.nickname,
        avatar: avatar ?? this.avatar,
        role: role ?? this.role,
        check: check ?? this.check,
        coinall: coinall ?? this.coinall,
        coinrank: coinrank ?? this.coinrank,
        beautyUid: beautyUid ?? this.beautyUid,
        birthday: birthday ?? this.birthday,
        age: age ?? this.age,
        sex: sex ?? this.sex,
        headImg: headImg ?? this.headImg,
        constellation: constellation ?? this.constellation,
        desc: desc ?? this.desc,
        coin: coin ?? this.coin,
        diamond: diamond ?? this.diamond,
        wealthLevel: wealthLevel ?? this.wealthLevel,
        wealthThisLevelNum: wealthThisLevelNum ?? this.wealthThisLevelNum,
        wealthNextLevelNum: wealthNextLevelNum ?? this.wealthNextLevelNum,
        wealthThisLevelStartNum:
            wealthThisLevelStartNum ?? this.wealthThisLevelStartNum,
        charmLevel: charmLevel ?? this.charmLevel,
        nobleLevel: nobleLevel ?? this.nobleLevel,
        nobleLevelName: nobleLevelName ?? this.nobleLevelName,
        mysteryMan: mysteryMan ?? this.mysteryMan,
        listStealth: listStealth ?? this.listStealth,
        fansNum: fansNum ?? this.fansNum,
        followNum: followNum ?? this.followNum,
        visitorNum: visitorNum ?? this.visitorNum,
        userUsedAvatarFrame: userUsedAvatarFrame ?? this.userUsedAvatarFrame,
        userUsedBubbledFrame: userUsedBubbledFrame ?? this.userUsedBubbledFrame,
        userUsedCarFrame: userUsedCarFrame ?? this.userUsedCarFrame,
        userUsedApproveBarFrame:
            userUsedApproveBarFrame ?? this.userUsedApproveBarFrame,
        userUsedSoundWaveFrame:
            userUsedSoundWaveFrame ?? this.userUsedSoundWaveFrame,
        userUsedTagFrame: userUsedTagFrame ?? this.userUsedTagFrame,
        userUsedDesignationFrame:
            userUsedDesignationFrame ?? this.userUsedDesignationFrame,
        avatarFrameDressConfigId:
            avatarFrameDressConfigId ?? this.avatarFrameDressConfigId,
        bubbleDressConfigId: bubbleDressConfigId ?? this.bubbleDressConfigId,
        carDressConfigId: carDressConfigId ?? this.carDressConfigId,
        approveBarDressConfigId:
            approveBarDressConfigId ?? this.approveBarDressConfigId,
        soundWaveConfigId: soundWaveConfigId ?? this.soundWaveConfigId,
        tagConfigId: tagConfigId ?? this.tagConfigId,
        designationConfigId: designationConfigId ?? this.designationConfigId,
        pure: pure ?? this.pure,
        beautyAccountInfo: beautyAccountInfo ?? this.beautyAccountInfo,
        authType: authType ?? this.authType,
        isGuildMember: isGuildMember ?? this.isGuildMember,
        showRelationshipCard: showRelationshipCard ?? this.showRelationshipCard,
        hiddenRelationship: hiddenRelationship ?? this.hiddenRelationship,
        isBlack: isBlack ?? this.isBlack,
        imgs: imgs ?? this.imgs,
        imgsSmall: imgsSmall ?? this.imgsSmall,
        tags: tags ?? this.tags,
        affiliatedGuildName: affiliatedGuildName ?? this.affiliatedGuildName,
        relationshipInfo: relationshipInfo ?? this.relationshipInfo,
        giftHailTotalNum: giftHailTotalNum ?? this.giftHailTotalNum,
        giftHailCompleteNum: giftHailCompleteNum ?? this.giftHailCompleteNum,
        isConcern: isConcern ?? this.isConcern,
        isNewBie: isNewBie ?? this.isNewBie,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['uid'] = uid;
    map['isGuildMaster'] = isGuildMaster;
    map['danaId'] = danaId;
    map['rid'] = rid;
    map['nickname'] = nickname;
    map['avatar'] = avatar;
    map['role'] = role;
    map['check'] = check;
    map['coinall'] = coinall;
    map['coinrank'] = coinrank;
    map['beautyUid'] = beautyUid;
    map['birthday'] = birthday;
    map['age'] = age;
    map['sex'] = sex;
    map['headImg'] = headImg;
    map['constellation'] = constellation;
    map['desc'] = desc;
    map['coin'] = coin;
    map['diamond'] = diamond;
    map['wealthLevel'] = wealthLevel;
    map['wealthThisLevelNum'] = wealthThisLevelNum;
    map['wealthNextLevelNum'] = wealthNextLevelNum;
    map['wealthThisLevelStartNum'] = wealthThisLevelStartNum;
    map['charmLevel'] = charmLevel;
    map['nobleLevel'] = nobleLevel;
    map['nobleLevelName'] = nobleLevelName;
    map['mysteryMan'] = mysteryMan;
    map['listStealth'] = listStealth;
    map['fansNum'] = fansNum;
    map['followNum'] = followNum;
    map['visitorNum'] = visitorNum;
    map['userUsedAvatarFrame'] = userUsedAvatarFrame;
    map['userUsedBubbledFrame'] = userUsedBubbledFrame;
    map['userUsedCarFrame'] = userUsedCarFrame;
    map['userUsedApproveBarFrame'] = userUsedApproveBarFrame;
    map['userUsedSoundWaveFrame'] = userUsedSoundWaveFrame;
    map['userUsedTagFrame'] = userUsedTagFrame;
    map['userUsedDesignationFrame'] = userUsedDesignationFrame;
    map['avatarFrameDressConfigId'] = avatarFrameDressConfigId;
    map['bubbleDressConfigId'] = bubbleDressConfigId;
    map['carDressConfigId'] = carDressConfigId;
    map['approveBarDressConfigId'] = approveBarDressConfigId;
    map['soundWaveConfigId'] = soundWaveConfigId;
    map['tagConfigId'] = tagConfigId;
    map['designationConfigId'] = designationConfigId;
    map['pure'] = pure;
    if (beautyAccountInfo != null) {
      map['beautyAccountInfo'] = beautyAccountInfo?.toJson();
    }
    map['authType'] = authType;
    map['isGuildMember'] = isGuildMember;
    map['showRelationshipCard'] = showRelationshipCard;
    map['hiddenRelationship'] = hiddenRelationship;
    map['isBlack'] = isBlack;
    map['imgs'] = imgs;
    map['imgsSmall'] = imgsSmall;
    map['tags'] = tags;
    map['affiliatedGuildName'] = affiliatedGuildName;
    map['relationshipInfo'] = relationshipInfo;
    map['giftHailTotalNum'] = giftHailTotalNum;
    map['giftHailCompleteNum'] = giftHailCompleteNum;
    map['isConcern'] = isConcern;
    map['isNewBie'] = isNewBie;
    return map;
  }
}

/// id : 3
/// beautyUid : "88888888"
/// uid : "200000023"
/// status : 1
/// effectiveTime : 1721978361
/// createdAt : 1721891961
/// updatedAt : 1721891961
/// wearStatus : 2

class BeautyAccountInfo {
  BeautyAccountInfo({
    this.id,
    this.beautyUid,
    this.uid,
    this.status,
    this.effectiveTime,
    this.createdAt,
    this.updatedAt,
    this.wearStatus,
  });

  BeautyAccountInfo.fromJson(dynamic json) {
    id = json['id'];
    beautyUid = json['beautyUid'];
    uid = json['uid'];
    status = json['status'];
    effectiveTime = json['effectiveTime'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    wearStatus = json['wearStatus'];
  }

  num? id;
  String? beautyUid;
  String? uid;
  num? status;
  num? effectiveTime;
  num? createdAt;
  num? updatedAt;
  num? wearStatus;

  BeautyAccountInfo copyWith({
    num? id,
    String? beautyUid,
    String? uid,
    num? status,
    num? effectiveTime,
    num? createdAt,
    num? updatedAt,
    num? wearStatus,
  }) =>
      BeautyAccountInfo(
        id: id ?? this.id,
        beautyUid: beautyUid ?? this.beautyUid,
        uid: uid ?? this.uid,
        status: status ?? this.status,
        effectiveTime: effectiveTime ?? this.effectiveTime,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        wearStatus: wearStatus ?? this.wearStatus,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['beautyUid'] = beautyUid;
    map['uid'] = uid;
    map['status'] = status;
    map['effectiveTime'] = effectiveTime;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    map['wearStatus'] = wearStatus;
    return map;
  }
}
