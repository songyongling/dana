/// id : "16"
/// title : "扭蛋"
/// identify : "raffle"
/// platform : ["1","2"]
/// packages : ["com.gxnn.shell"]
/// position : "1"
/// pic : "https://s1.huanting.top/dev/2024-01-23/16-103ht1706000067373955026.png"
/// picW : "100"
/// picH : "100"
/// url : "https://dev-h5.huanting.top/game/eggGame"
/// popupType : "2"
/// channel : null

class PopupEntity {
  PopupEntity({
    this.id,
    this.title,
    this.identify,
    this.platform,
    this.packages,
    this.position,
    this.pic,
    this.picW,
    this.picH,
    this.url,
    this.popupType,
    this.channel,});

  PopupEntity.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    identify = json['identify'];
    platform = json['platform'] != null ? json['platform'].cast<String>() : [];
    packages = json['packages'] != null ? json['packages'].cast<String>() : [];
    position = json['position'];
    pic = json['pic'];
    picW = json['picW'];
    picH = json['picH'];
    url = json['url'];
    popupType = json['popupType'];
    channel = json['channel'];
  }
  String? id;
  String? title;
  String? identify;
  List<String>? platform;
  List<String>? packages;
  String? position;
  String? pic;
  String? picW;
  String? picH;
  String? url;
  String? popupType;
  dynamic channel;
  PopupEntity copyWith({  String? id,
    String? title,
    String? identify,
    List<String>? platform,
    List<String>? packages,
    String? position,
    String? pic,
    String? picW,
    String? picH,
    String? url,
    String? popupType,
    dynamic channel,
  }) => PopupEntity(  id: id ?? this.id,
    title: title ?? this.title,
    identify: identify ?? this.identify,
    platform: platform ?? this.platform,
    packages: packages ?? this.packages,
    position: position ?? this.position,
    pic: pic ?? this.pic,
    picW: picW ?? this.picW,
    picH: picH ?? this.picH,
    url: url ?? this.url,
    popupType: popupType ?? this.popupType,
    channel: channel ?? this.channel,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['identify'] = identify;
    map['platform'] = platform;
    map['packages'] = packages;
    map['position'] = position;
    map['pic'] = pic;
    map['picW'] = picW;
    map['picH'] = picH;
    map['url'] = url;
    map['popupType'] = popupType;
    map['channel'] = channel;
    return map;
  }

}