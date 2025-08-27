/// fuid : "0"
/// tuid : "1"
/// moneyCoin : ""
/// remarks : "0"
/// redId : "0"
/// tinfo : {"uid":"200000051","rid":"200000051","nickname":"敏感的外套","headImg":"https://s1.tjyuxi.xyz/2023-08-18/16-103ht1692348055795168487.png"}

class RedPacketMessageEntity {
  RedPacketMessageEntity({
    this.fuid,
    this.tuid,
    this.moneyCoin,
    this.remarks,
    this.redId,
    this.nickname,
    this.avatar,
    this.status,
    this.receiveAt,
    this.expireAt,
  });

  RedPacketMessageEntity.fromJson(dynamic json) {
    fuid = json['fuid'];
    tuid = json['tuid'];
    moneyCoin = json['moneyCoin'];
    remarks = json['remarks'];
    if (!'${json['redId']}'.contains('{')) redId = json['redId'];
    nickname = json['nickname'];
    avatar = json['avatar'];
    status = json['status'];
    receiveAt = json['receiveAt'];
    expireAt = json['expireAt'];
  }

  String? fuid;
  String? tuid;
  String? moneyCoin;
  String? remarks;
  num? redId;
  String? nickname;
  String? avatar;
  Object? status;
  String? receiveAt;
  String? expireAt;

  RedPacketMessageEntity copyWith({
    String? fuid,
    String? tuid,
    String? moneyCoin,
    String? remarks,
    num? redId,
    String? nickname,
    String? avatar,
    num? status,
    String? receiveAt,
    String? expireAt,
  }) =>
      RedPacketMessageEntity(
        fuid: fuid ?? this.fuid,
        tuid: tuid ?? this.tuid,
        moneyCoin: moneyCoin ?? this.moneyCoin,
        remarks: remarks ?? this.remarks,
        redId: redId ?? this.redId,
        nickname: nickname ?? this.nickname,
        avatar: avatar ?? this.avatar,
        status: status ?? this.status,
        receiveAt: receiveAt ?? this.receiveAt,
        expireAt: expireAt ?? this.expireAt,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['fuid'] = fuid;
    map['tuid'] = tuid;
    map['moneyCoin'] = moneyCoin;
    map['remarks'] = remarks;
    map['redId'] = redId;

    map['avatar'] = avatar;
    map['status'] = status;
    map['receiveAt'] = receiveAt;
    map['expireAt'] = expireAt;
    return map;
  }
}
