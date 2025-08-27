
/// avatarFrame : [{"intro":"","url":"https://s1.tjyuxi.xyz/dev/2024-04-23/16-103ht1713861407680545822.png","mp4url":"https://s1.tjyuxi.xyz/dev/2024-04-23/16-103ht1713861403043160202.svga","fusion":"0","welcome":""}]
/// bubble : [{"intro":"","url":"https://s1.tjyuxi.xyz/dev/2024-04-23/16-103ht1713861407680545822.png","mp4url":"https://s1.tjyuxi.xyz/dev/2024-04-23/16-103ht1713861403043160202.svga","fusion":"0","welcome":""}]

class MineLevelDetailEntity {
  MineLevelDetailEntity({
    this.avatarFrame,
    this.bubble,});

  MineLevelDetailEntity.fromJson(dynamic json) {
    if (json['avatarFrame'] != null) {
      avatarFrame = [];
      json['avatarFrame'].forEach((v) {
        avatarFrame?.add(AvatarFrame.fromJson(v));
      });
    }
    if (json['bubble'] != null) {
      bubble = [];
      json['bubble'].forEach((v) {
        bubble?.add(AvatarFrame.fromJson(v));
      });
    }
  }
  List<AvatarFrame>? avatarFrame;
  List<AvatarFrame>? bubble;
  MineLevelDetailEntity copyWith({  List<AvatarFrame>? avatarFrame,
    List<AvatarFrame>? bubble,
  }) => MineLevelDetailEntity(  avatarFrame: avatarFrame ?? this.avatarFrame,
    bubble: bubble ?? this.bubble,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (avatarFrame != null) {
      map['avatarFrame'] = avatarFrame?.map((v) => v.toJson()).toList();
    }
    if (bubble != null) {
      map['bubble'] = bubble?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// intro : ""
/// url : "https://s1.tjyuxi.xyz/dev/2024-04-23/16-103ht1713861407680545822.png"
/// mp4url : "https://s1.tjyuxi.xyz/dev/2024-04-23/16-103ht1713861403043160202.svga"
/// fusion : "0"
/// welcome : ""

class AvatarFrame {
  AvatarFrame({
    this.intro,
    this.url,
    this.mp4url,
    this.fusion,
    this.welcome,
  this.days});

  AvatarFrame.fromJson(dynamic json) {
    intro = json['intro'];
    url = json['url'];
    mp4url = json['mp4url'];
    fusion = json['fusion'];
    welcome = json['welcome'];
    days = json['days'];
  }
  String? intro;
  String? url;
  String? mp4url;
  String? fusion;
  String? welcome;
  num? days;
  AvatarFrame copyWith({  String? intro,
    String? url,
    String? mp4url,
    String? fusion,
    String? welcome,
    num? days,
  }) => AvatarFrame(  intro: intro ?? this.intro,
    url: url ?? this.url,
    mp4url: mp4url ?? this.mp4url,
    fusion: fusion ?? this.fusion,
    welcome: welcome ?? this.welcome,
    days: days ?? this.days,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['intro'] = intro;
    map['url'] = url;
    map['mp4url'] = mp4url;
    map['fusion'] = fusion;
    map['welcome'] = welcome;
    map['days'] =days;
    return map;
  }

}