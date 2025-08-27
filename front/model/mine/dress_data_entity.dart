

/// uid : "104"
/// did : 20
/// title : "好东西"
/// body : "{\"intro\":\"\",\"url\":\"https:\\/\\/s1.tjyuxi.xyz\\/dev\\/2024-04-23\\/16-103ht1713861407680545822.png\",\"mp4url\":\"https:\\/\\/s1.tjyuxi.xyz\\/dev\\/2024-04-23\\/16-103ht1713861403043160202.svga\",\"fusion\":\"0\",\"welcome\":\"\"}"
/// type : 1
/// status : 1
/// endTime : 1819468923874
/// updatedAt : 1719483072349
/// days : 1157
/// bodyDto : {"intro":"","url":"https://s1.tjyuxi.xyz/dev/2024-04-23/16-103ht1713861407680545822.png","mp4url":"https://s1.tjyuxi.xyz/dev/2024-04-23/16-103ht1713861403043160202.svga","fusion":"0","welcome":"","days":0}

class DressDataEntity {
  DressDataEntity({
    this.id,
    this.uid,
    this.did,
    this.title,
    this.body,
    this.type,
    this.status,
    this.endTime,
    this.updatedAt,
    this.days,
    this.diamond,
    this.bodyDto,
  });

  DressDataEntity.fromJson(dynamic json) {
    id = json['id'];
    uid = json['uid'];
    did = json['did'];
    title = json['title'];
    body = json['body'];
    type = json['type'];
    status = json['status'];
    endTime = json['endTime'];
    updatedAt = json['updatedAt'];
    days = json['days'];
    diamond = json['diamond'];
    bodyDto =
        json['bodyDto'] != null ? BodyDto.fromJson(json['bodyDto']) : null;
  }
  String? id;
  String? uid;
  num? did;
  String? title;
  String? body;
  num? type;
  num? status;
  num? endTime;
  num? updatedAt;
  num? days;
  num? diamond;
  BodyDto? bodyDto;

  DressDataEntity copyWith({
    String? id,
    String? uid,
    num? did,
    String? title,
    String? body,
    num? type,
    num? status,
    num? endTime,
    num? updatedAt,
    num? days,
    num? diamond,
    BodyDto? bodyDto,
  }) =>
      DressDataEntity(
        id: id ?? this.id,
        uid: uid ?? this.uid,
        did: did ?? this.did,
        title: title ?? this.title,
        body: body ?? this.body,
        type: type ?? this.type,
        status: status ?? this.status,
        endTime: endTime ?? this.endTime,
        updatedAt: updatedAt ?? this.updatedAt,
        days: days ?? this.days,
        diamond: diamond?? this.diamond,
        bodyDto: bodyDto ?? this.bodyDto,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['uid'] = uid;
    map['did'] = did;
    map['title'] = title;
    map['body'] = body;
    map['type'] = type;
    map['status'] = status;
    map['endTime'] = endTime;
    map['updatedAt'] = updatedAt;
    map['days'] = days;
    if (bodyDto != null) {
      map['bodyDto'] = bodyDto?.toJson();
    }
    map['diamond'] = diamond;
    return map;
  }
}

/// intro : ""
/// url : "https://s1.tjyuxi.xyz/dev/2024-04-23/16-103ht1713861407680545822.png"
/// mp4url : "https://s1.tjyuxi.xyz/dev/2024-04-23/16-103ht1713861403043160202.svga"
/// fusion : "0"
/// welcome : ""
/// days : 0

class BodyDto {
  BodyDto({
    this.intro,
    this.url,
    this.mp4url,
    this.fusion,
    this.welcome,
    this.days,
  });

  BodyDto.fromJson(dynamic json) {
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

  BodyDto copyWith({
    String? intro,
    String? url,
    String? mp4url,
    String? fusion,
    String? welcome,
    num? days,
  }) =>
      BodyDto(
        intro: intro ?? this.intro,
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
    map['days'] = days;
    return map;
  }
}
