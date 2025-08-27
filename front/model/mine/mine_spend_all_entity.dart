/// retCount : 1
/// expenditureCount : 1
/// incomeCount : 0
/// retList : [{"id":17196565688550000005,"title":"金币兑换钻石   12","coin":12,"diamond":0.0,"diamondBalance":1123.0,"coinBalance":58,"imgUrl":null,"num":0,"giftNum":"-12","giftName":"","giftPic":"","days":0,"outcome":"-12","obtainId":900000001,"obtainName":"","obtainImg":"","createdAt":1719656568858,"source":""}]

class MineSpendAllEntity {
  MineSpendAllEntity({
    this.retCount,
    this.expenditureCount,
    this.incomeCount,
    this.retList,});

  MineSpendAllEntity.fromJson(dynamic json) {
    retCount = json['retCount'];
    expenditureCount = json['expenditureCount'];
    incomeCount = json['incomeCount'];
    if (json['retList'] != null) {
      retList = [];
      json['retList'].forEach((v) {
        retList?.add(RetList.fromJson(v));
      });
    }
  }
  num? retCount;
  num? expenditureCount;
  num? incomeCount;
  List<RetList>? retList;
  MineSpendAllEntity copyWith({  num? retCount,
    num? expenditureCount,
    num? incomeCount,
    List<RetList>? retList,
  }) => MineSpendAllEntity(  retCount: retCount ?? this.retCount,
    expenditureCount: expenditureCount ?? this.expenditureCount,
    incomeCount: incomeCount ?? this.incomeCount,
    retList: retList ?? this.retList,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['retCount'] = retCount;
    map['expenditureCount'] = expenditureCount;
    map['incomeCount'] = incomeCount;
    if (retList != null) {
      map['retList'] = retList?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 17196565688550000005
/// title : "金币兑换钻石   12"
/// coin : 12
/// diamond : 0.0
/// diamondBalance : 1123.0
/// coinBalance : 58
/// imgUrl : null
/// num : 0
/// giftNum : "-12"
/// giftName : ""
/// giftPic : ""
/// days : 0
/// outcome : "-12"
/// obtainId : 900000001
/// obtainName : ""
/// obtainImg : ""
/// createdAt : 1719656568858
/// source : ""

class RetList {
  RetList({
    this.id,
    this.title,
    this.coin,
    this.diamond,
    this.diamondBalance,
    this.coinBalance,
    this.imgUrl,
    this.num0,
    this.giftNum,
    this.giftName,
    this.giftPic,
    this.days,
    this.outcome,
    this.obtainId,
    this.obtainName,
    this.obtainImg,
    this.createdAt,
    this.source,});

  RetList.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    coin = json['coin'];
    diamond = json['diamond'];
    diamondBalance = json['diamondBalance'];
    coinBalance = json['coinBalance'];
    imgUrl = json['imgUrl'];
    num0 = json['num'];
    giftNum = json['giftNum'];
    giftName = json['giftName'];
    giftPic = json['giftPic'];
    days = json['days'];
    outcome = json['outcome'];
    obtainId = json['obtainId'];
    obtainName = json['obtainName'];
    obtainImg = json['obtainImg'];
    createdAt = json['createdAt'];
    source = json['source'];
  }
  num? id;
  String? title;
  num? coin;
  num? diamond;
  num? diamondBalance;
  num? coinBalance;
  dynamic imgUrl;
  num? num0;
  String? giftNum;
  String? giftName;
  String? giftPic;
  num? days;
  String? outcome;
  String? obtainId;
  String? obtainName;
  String? obtainImg;
  num? createdAt;
  String? source;
  RetList copyWith({  num? id,
    String? title,
    num? coin,
    num? diamond,
    num? diamondBalance,
    num? coinBalance,
    dynamic imgUrl,
    num? num0,
    String? giftNum,
    String? giftName,
    String? giftPic,
    num? days,
    String? outcome,
    String? obtainId,
    String? obtainName,
    String? obtainImg,
    num? createdAt,
    String? source,
  }) => RetList(  id: id ?? this.id,
    title: title ?? this.title,
    coin: coin ?? this.coin,
    diamond: diamond ?? this.diamond,
    diamondBalance: diamondBalance ?? this.diamondBalance,
    coinBalance: coinBalance ?? this.coinBalance,
    imgUrl: imgUrl ?? this.imgUrl,
    num0: num0 ?? this.num0,
    giftNum: giftNum ?? this.giftNum,
    giftName: giftName ?? this.giftName,
    giftPic: giftPic ?? this.giftPic,
    days: days ?? this.days,
    outcome: outcome ?? this.outcome,
    obtainId: obtainId ?? this.obtainId,
    obtainName: obtainName ?? this.obtainName,
    obtainImg: obtainImg ?? this.obtainImg,
    createdAt: createdAt ?? this.createdAt,
    source: source ?? this.source,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['coin'] = coin;
    map['diamond'] = diamond;
    map['diamondBalance'] = diamondBalance;
    map['coinBalance'] = coinBalance;
    map['imgUrl'] = imgUrl;
    map['num'] = num;
    map['giftNum'] = giftNum;
    map['giftName'] = giftName;
    map['giftPic'] = giftPic;
    map['days'] = days;
    map['outcome'] = outcome;
    map['obtainId'] = obtainId;
    map['obtainName'] = obtainName;
    map['obtainImg'] = obtainImg;
    map['createdAt'] = createdAt;
    map['source'] = source;
    return map;
  }

}