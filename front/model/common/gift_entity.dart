import 'dart:convert';

class GiftEntity {
  GiftEntity({
      this.categories, 
      this.configs,});

  GiftEntity.fromJson(dynamic json) {
    if (json['categories'] != null) {
      categories = [];
      json['categories'].forEach((v) {
        categories?.add(GiftCategory.fromJson(v));
      });
    }
    if (json['configs'] != null) {
      configs = [];
      json['configs'].forEach((v) {
        configs?.add(Gift.fromJson(v));
      });
    }
  }
  List<GiftCategory>? categories;
  List<Gift>? configs;
}

class Gift {
  Gift({
      this.id, 
      this.cid, 
      this.title, 
      this.type,
      this.price, 
      this.isShow, 
      this.sort, 
      this.pic1x,
      this.pic2x, 
      this.animation,
      this.smallIcon,
      this.labelImg, 
      this.labelH5Url, 
      this.combo, 
      this.weekGift,
      this.select,
      this.giftOpenNobleLevel,
      this.giftOpenLevel,
      this.giftStartTime,
      this.giftEndTime,
      this.total,
       this.isStock,
  });


  Gift.fromJson(dynamic json) {
    id = json['id'];
    giftOpenNobleLevel = json['giftOpenNobleLevel'];
    giftOpenLevel = json['giftOpenLevel'];
    giftStartTime = json['giftStartTime'];
    giftEndTime = json['giftEndTime'];
    cid = json['cid'];
    title = json['title'];
    type = json['type'];
    price = json['price'];
    isShow = json['isShow'];
    sort = json['sort'];
    pic1x = json['pic1x'] != null ? Pic.fromJson(json['pic1x']) : null;
    pic2x = json['pic2x'] != null ? Pic.fromJson(json['pic2x']) : null;
    animation = json['animation'];
    smallIcon = json['smallIcon'] != null ? json['smallIcon'].cast<String>() : [];
    labelImg = json['labelImg'];
    labelH5Url = json['labelH5Url'];
    combo = json['combo'];
    weekGift = json['weekGift'];
    total = json['total'];
  }
  String? id;
  String? cid;
  String? title;
  String? type;
  String? price;
  int? isShow;
  int? sort;
  Pic? pic1x;
  Pic? pic2x;
  String? animation;
  List<String>? smallIcon;
  String? labelImg;
  String? labelH5Url;
  int? combo;
  bool? weekGift;
  bool? select;
  String? giftOpenNobleLevel;
  String? giftOpenLevel;
  String? giftStartTime;
  String? giftEndTime;
  int? total;
  bool? isStock;
}

class AnimationExtra {
  AnimationExtra({
      this.isUpgrade, 
      this.upgradeItems,});

  AnimationExtra.fromJson(dynamic json) {
    isUpgrade = json['isUpgrade'];
    if (json['upgradeItems'] != null) {
      upgradeItems = [];
      json['upgradeItems'].forEach((v) {
        upgradeItems?.add(UpgradeItems.fromJson(v));
      });
    }
  }
  int? isUpgrade;
  List<UpgradeItems>? upgradeItems;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isUpgrade'] = isUpgrade;
    if (upgradeItems != null) {
      map['upgradeItems'] = upgradeItems?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class UpgradeItems {
  UpgradeItems({
      this.triggerNum, 
      this.triggerUrl, 
      this.type,});

  UpgradeItems.fromJson(dynamic json) {
    triggerNum = json['triggerNum'];
    triggerUrl = json['triggerUrl'];
    type = json['type'];
  }
  int? triggerNum;
  String? triggerUrl;
  int? type;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['triggerNum'] = triggerNum;
    map['triggerUrl'] = triggerUrl;
    map['type'] = type;
    return map;
  }

}

class Pic {
  Pic({
      this.url, 
      this.width, 
      this.height,});

  Pic.fromJson(dynamic json) {
    if(json is String){
      json = jsonDecode(json);
    }
    url = json['url'];
    width = (json['width'] is int)?"${json['width']}":json['width'];
    height = (json['height'] is int)?"${json['height']}":json['height'];
  }
  String? url;
  String? width;
  String? height;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['url'] = url;
    map['width'] = width;
    map['height'] = height;
    return map;
  }

}

class GiftCategory {
  GiftCategory({
      this.id, 
      this.name,});

  GiftCategory.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
  }
  String? id;
  String? name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    return map;
  }

}