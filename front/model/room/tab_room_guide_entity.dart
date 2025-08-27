/// pic : {"uid":104,"key":"poster","val":"https://s1.tjyuxi.xyz/dev/2024-05-23/10-103ht1716430883214583942.jpg","createdAt":1716430884,"updatedAt":1716430884}
/// title : "游戏厅"
/// labelPic : "https://s1.tjyuxi.xyz/dev/2023-12-14/15-103ht1702537379119951907.png"
/// labelName : ""
/// rid : "1003192"
/// uid : "1"

class TabRoomGuideEntity {
  TabRoomGuideEntity({
    this.pic,
    this.title,
    this.labelPic,
    this.labelName,
    this.rid,
    this.uid,});

  TabRoomGuideEntity.fromJson(dynamic json) {
    pic = json['pic'] != null ? Pic.fromJson(json['pic']) : null;
    title = json['title'];
    labelPic = json['labelPic'];
    labelName = json['labelName'];
    rid = json['rid'];
    uid = json['uid'];
  }
  Pic? pic;
  String? title;
  String? labelPic;
  String? labelName;
  String? rid;
  String? uid;
  TabRoomGuideEntity copyWith({  Pic? pic,
    String? title,
    String? labelPic,
    String? labelName,
    String? rid,
    String? uid,
  }) => TabRoomGuideEntity(  pic: pic ?? this.pic,
    title: title ?? this.title,
    labelPic: labelPic ?? this.labelPic,
    labelName: labelName ?? this.labelName,
    rid: rid ?? this.rid,
    uid: uid ?? this.uid,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (pic != null) {
      map['pic'] = pic?.toJson();
    }
    map['title'] = title;
    map['labelPic'] = labelPic;
    map['labelName'] = labelName;
    map['rid'] = rid;
    map['uid'] = uid;
    return map;
  }

}

/// uid : 104
/// key : "poster"
/// val : "https://s1.tjyuxi.xyz/dev/2024-05-23/10-103ht1716430883214583942.jpg"
/// createdAt : 1716430884
/// updatedAt : 1716430884

class Pic {
  Pic({
    this.uid,
    this.key,
    this.val,
    this.createdAt,
    this.updatedAt,});

  Pic.fromJson(dynamic json) {
    uid = json['uid'];
    key = json['key'];
    val = json['val'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }
  num? uid;
  String? key;
  String? val;
  num? createdAt;
  num? updatedAt;
  Pic copyWith({  num? uid,
    String? key,
    String? val,
    num? createdAt,
    num? updatedAt,
  }) => Pic(  uid: uid ?? this.uid,
    key: key ?? this.key,
    val: val ?? this.val,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['uid'] = uid;
    map['key'] = key;
    map['val'] = val;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    return map;
  }

}