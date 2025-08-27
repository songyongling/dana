/// createdAt : 0
/// updatedAt : 0

class CountryEntity {
  CountryEntity({
    this.id,
    this.code,
    this.name,
    this.regionCode,
    this.imgUrl,
    this.hot,
  });

  CountryEntity.fromJson(dynamic json) {
    id = json['id'];
    code = json['code'];
    name = json['name'];
    regionCode = json['regionCode'];
    imgUrl = json['imgUrl'];
    hot = json['hot'];
  }

  int? id;
  int? hot;
  String? code;
  String? name;
  String? regionCode;
  String? imgUrl;

  /// Convert the CountryEntity instance to a JSON object
  /// 将 CountryEntity 实例转换为 JSON 对象
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['code'] = code;
    map['name'] = name;
    map['regionCode'] = regionCode;
    map['imgUrl'] = imgUrl;
    map['hot'] = hot;
    return map;
  }
}