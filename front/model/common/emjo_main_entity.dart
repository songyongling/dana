class EmjoMainEntity {
  EmjoMainEntity({
      this.emojiList, 
      this.emojiTabs,});

  EmjoMainEntity.fromJson(dynamic json) {
    if (json['emojiList'] != null) {
      emojiList = [];
      json['emojiList'].forEach((v) {
        emojiList?.add(EmojiList.fromJson(v));
      });
    }
    if (json['emojiTabs'] != null) {
      emojiTabs = [];
      json['emojiTabs'].forEach((v) {
        emojiTabs?.add(EmojiTabs.fromJson(v));
      });
    }
  }
  List<EmojiList>? emojiList;
  List<EmojiTabs>? emojiTabs;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (emojiList != null) {
      map['emojiList'] = emojiList?.map((v) => v.toJson()).toList();
    }
    if (emojiTabs != null) {
      map['emojiTabs'] = emojiTabs?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class EmojiTabs {
  EmojiTabs({
      this.id, 
      this.name, 
      this.url, 
      this.sort, 
      this.content, 
      this.emojiList,});

  EmojiTabs.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    url = json['url'];
    sort = json['sort'];
    content = json['content'];
    emojiList = json['emojiList'];
  }
  int? id;
  String? name;
  String? url;
  int? sort;
  dynamic content;
  dynamic emojiList;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['url'] = url;
    map['sort'] = sort;
    map['content'] = content;
    map['emojiList'] = emojiList;
    return map;
  }

}

class EmojiList {
  EmojiList({
      this.name, 
      this.url, 
      this.vip, 
      this.tagId, 
      this.status, 
      this.sort, 
      this.img, 
      this.type, 
      this.errorMessage,});

  EmojiList.fromJson(dynamic json) {
    name = json['name'];
    url = json['url'];
    vip = json['vip'];
    tagId = json['tagId'];
    status = json['status'];
    sort = json['sort'];
    img = json['img'];
    type = json['type'];
    errorMessage = json['errorMessage'];
  }
  String? name;
  String? url;
  int? vip;
  int? tagId;
  int? status;
  int? sort;
  String? img;
  ///1
  String? type;
  String? errorMessage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['url'] = url;
    map['vip'] = vip;
    map['tagId'] = tagId;
    map['status'] = status;
    map['sort'] = sort;
    map['img'] = img;
    map['type'] = type;
    map['errorMessage'] = errorMessage;
    return map;
  }

}