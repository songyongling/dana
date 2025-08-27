/// gift_wall_conf : {"give_light":0,"gift_total":1,"conf":{"empiric_value":0,"distance_empiric":666,"end_val":666,"grade":1,"icon":"https://s1.tjyuxi.xyz/2024-05-17/15-103ht1715929824605636000.png","breeder_info":{"nickname":null,"headImg":null,"feedVal":null},"start_val":0},"obtain_light":0}
/// total : 1
/// light : 0
/// listElement : [{"giftId":1,"title":"小星星","price":1,"spic":"https://s1.tjyuxi.xyz/dev/2024-04-23/10-103ht1713840421271267244.png","light":0,"num":0}]

class GiftWallEntity {
  GiftWallEntity({
    this.giftWallConf,
    this.total,
    this.light,
    this.list,});

  GiftWallEntity.fromJson(dynamic json) {
    giftWallConf = json['gift_wall_conf'] != null ? GiftWallConf.fromJson(json['gift_wall_conf']) : null;
    total = json['total'];
    light = json['light'];
    if (json['list'] != null) {
      list = [];
      json['list'].forEach((v) {
        list?.add(ListElement.fromJson(v));
      });
    }
  }
  GiftWallConf? giftWallConf;
  num? total;
  num? light;
  List<ListElement>? list;
  GiftWallEntity copyWith({  GiftWallConf? giftWallConf,
    num? total,
    num? light,
    List<ListElement>? listElement,
  }) => GiftWallEntity(  giftWallConf: giftWallConf ?? this.giftWallConf,
    total: total ?? this.total,
    light: light ?? this.light,
    list: listElement ?? this.list,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (giftWallConf != null) {
      map['gift_wall_conf'] = giftWallConf?.toJson();
    }
    map['total'] = total;
    map['light'] = light;
    if (list != null) {
      map['list'] = list?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// giftId : 1
/// title : "小星星"
/// price : 1
/// spic : "https://s1.tjyuxi.xyz/dev/2024-04-23/10-103ht1713840421271267244.png"
/// light : 0
/// num : 0

class ListElement {
  ListElement({
    this.giftId,
    this.title,
    this.price,
    this.spic,
    this.light,
    this.number,});

  ListElement.fromJson(dynamic json) {
    giftId = json['giftId'];
    title = json['title'];
    price = json['price'];
    spic = json['spic'];
    light = json['light'];
    number = json['num'];
  }
  num? giftId;
  String? title;
  num? price;
  String? spic;
  num? light;
  num? number;
  ListElement copyWith({  num? giftId,
    String? title,
    num? price,
    String? spic,
    num? light,
    num? number,
  }) => ListElement(  giftId: giftId ?? this.giftId,
    title: title ?? this.title,
    price: price ?? this.price,
    spic: spic ?? this.spic,
    light: light ?? this.light,
    number: number ?? this.number,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['giftId'] = giftId;
    map['title'] = title;
    map['price'] = price;
    map['spic'] = spic;
    map['light'] = light;
    map['num'] = number;
    return map;
  }

}

/// give_light : 0
/// gift_total : 1
/// conf : {"empiric_value":0,"distance_empiric":666,"end_val":666,"grade":1,"icon":"https://s1.tjyuxi.xyz/2024-05-17/15-103ht1715929824605636000.png","breeder_info":{"nickname":null,"headImg":null,"feedVal":null},"start_val":0}
/// obtain_light : 0

class GiftWallConf {
  GiftWallConf({
    this.giveLight,
    this.giftTotal,
    this.conf,
    this.obtainLight,});

  GiftWallConf.fromJson(dynamic json) {
    giveLight = json['give_light'];
    giftTotal = json['gift_total'];
    conf = json['conf'] != null ? Conf.fromJson(json['conf']) : null;
    obtainLight = json['obtain_light'];
  }
  num? giveLight;
  num? giftTotal;
  Conf? conf;
  num? obtainLight;
  GiftWallConf copyWith({  num? giveLight,
    num? giftTotal,
    Conf? conf,
    num? obtainLight,
  }) => GiftWallConf(  giveLight: giveLight ?? this.giveLight,
    giftTotal: giftTotal ?? this.giftTotal,
    conf: conf ?? this.conf,
    obtainLight: obtainLight ?? this.obtainLight,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['give_light'] = giveLight;
    map['gift_total'] = giftTotal;
    if (conf != null) {
      map['conf'] = conf?.toJson();
    }
    map['obtain_light'] = obtainLight;
    return map;
  }

}

/// empiric_value : 0
/// distance_empiric : 666
/// end_val : 666
/// grade : 1
/// icon : "https://s1.tjyuxi.xyz/2024-05-17/15-103ht1715929824605636000.png"
/// breeder_info : {"nickname":null,"headImg":null,"feedVal":null}
/// start_val : 0

class Conf {
  Conf({
    this.empiricValue,
    this.distanceEmpiric,
    this.endVal,
    this.grade,
    this.icon,
    this.breederInfo,
    this.startVal,});

  Conf.fromJson(dynamic json) {
    empiricValue = json['empiric_value'];
    distanceEmpiric = json['distance_empiric'];
    endVal = json['end_val'];
    grade = json['grade'];
    icon = json['icon'];
    breederInfo = json['breeder_info'] != null ? BreederInfo.fromJson(json['breeder_info']) : null;
    startVal = json['start_val'];
  }
  num? empiricValue;
  num? distanceEmpiric;
  num? endVal;
  num? grade;
  String? icon;
  BreederInfo? breederInfo;
  num? startVal;
  Conf copyWith({  num? empiricValue,
    num? distanceEmpiric,
    num? endVal,
    num? grade,
    String? icon,
    BreederInfo? breederInfo,
    num? startVal,
  }) => Conf(  empiricValue: empiricValue ?? this.empiricValue,
    distanceEmpiric: distanceEmpiric ?? this.distanceEmpiric,
    endVal: endVal ?? this.endVal,
    grade: grade ?? this.grade,
    icon: icon ?? this.icon,
    breederInfo: breederInfo ?? this.breederInfo,
    startVal: startVal ?? this.startVal,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['empiric_value'] = empiricValue;
    map['distance_empiric'] = distanceEmpiric;
    map['end_val'] = endVal;
    map['grade'] = grade;
    map['icon'] = icon;
    if (breederInfo != null) {
      map['breeder_info'] = breederInfo?.toJson();
    }
    map['start_val'] = startVal;
    return map;
  }

}

/// nickname : null
/// headImg : null
/// feedVal : null

class BreederInfo {
  BreederInfo({
    this.nickname,
    this.headImg,
    this.feedVal,});

  BreederInfo.fromJson(dynamic json) {
    nickname = json['nickname'];
    headImg = json['headImg'];
    feedVal = json['feedVal'];
  }
  dynamic nickname;
  dynamic headImg;
  dynamic feedVal;
  BreederInfo copyWith({  dynamic nickname,
    dynamic headImg,
    dynamic feedVal,
  }) => BreederInfo(  nickname: nickname ?? this.nickname,
    headImg: headImg ?? this.headImg,
    feedVal: feedVal ?? this.feedVal,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['nickname'] = nickname;
    map['headImg'] = headImg;
    map['feedVal'] = feedVal;
    return map;
  }

}