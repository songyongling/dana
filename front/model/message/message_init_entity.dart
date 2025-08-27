/// redEnvelope : "0"
/// userStatus : "1"
/// inRuid : ""
/// isBlack : "0"
/// myBlack : "0"
/// tinfo : {"uid":"200000051","rid":"200000051","nickname":"敏感的外套","headImg":"https://s1.tjyuxi.xyz/2023-08-18/16-103ht1692348055795168487.png"}

class MessageInitEntity {
  MessageInitEntity({
    this.redEnvelope,
    this.userStatus,
    this.inRuid,
    this.isBlack,
    this.myBlack,
    this.tinfo,});

  MessageInitEntity.fromJson(dynamic json) {
    redEnvelope = json['redEnvelope'];
    userStatus = json['userStatus'];
    inRuid = json['inRuid'];
    isBlack = json['isBlack'];
    myBlack = json['myBlack'];
    tinfo = json['tinfo'] != null ? Tinfo.fromJson(json['tinfo']) : null;
  }
  String? redEnvelope;
  String? userStatus;
  String? inRuid;
  String? isBlack;
  String? myBlack;
  Tinfo? tinfo;
  MessageInitEntity copyWith({  String? redEnvelope,
    String? userStatus,
    String? inRuid,
    String? isBlack,
    String? myBlack,
    Tinfo? tinfo,
  }) => MessageInitEntity(  redEnvelope: redEnvelope ?? this.redEnvelope,
    userStatus: userStatus ?? this.userStatus,
    inRuid: inRuid ?? this.inRuid,
    isBlack: isBlack ?? this.isBlack,
    myBlack: myBlack ?? this.myBlack,
    tinfo: tinfo ?? this.tinfo,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['redEnvelope'] = redEnvelope;
    map['userStatus'] = userStatus;
    map['inRuid'] = inRuid;
    map['isBlack'] = isBlack;
    map['myBlack'] = myBlack;
    if (tinfo != null) {
      map['tinfo'] = tinfo?.toJson();
    }
    return map;
  }

}

/// uid : "200000051"
/// rid : "200000051"
/// nickname : "敏感的外套"
/// headImg : "https://s1.tjyuxi.xyz/2023-08-18/16-103ht1692348055795168487.png"

class Tinfo {
  Tinfo({
    this.uid,
    this.rid,
    this.nickname,
    this.headImg,});

  Tinfo.fromJson(dynamic json) {
    uid = json['uid'];
    rid = json['rid'];
    nickname = json['nickname'];
    headImg = json['headImg'];
  }
  String? uid;
  String? rid;
  String? nickname;
  String? headImg;
  Tinfo copyWith({  String? uid,
    String? rid,
    String? nickname,
    String? headImg,
  }) => Tinfo(  uid: uid ?? this.uid,
    rid: rid ?? this.rid,
    nickname: nickname ?? this.nickname,
    headImg: headImg ?? this.headImg,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['uid'] = uid;
    map['rid'] = rid;
    map['nickname'] = nickname;
    map['headImg'] = headImg;
    return map;
  }

}