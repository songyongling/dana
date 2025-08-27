class ExtUserModel {
  ExtUserModel({
      this.uid, 
      this.key, 
      this.value, 
      this.createdAt, 
      this.updatedAt,});

  ExtUserModel.fromJson(dynamic json) {
    uid = json['uid'];
    key = json['key'];
    value = json['value'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }
  String? uid;
  String? key;
  String? value;
  int? createdAt;
  int? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['uid'] = uid;
    map['key'] = key;
    map['value'] = value;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    return map;
  }

  static List<ExtUserModel> fromJsonArray(List<dynamic> data) {
    List<ExtUserModel> list = [];
    for (var value in data) {
      if (value is Map) {
        var wallModel = ExtUserModel.fromJson(value.cast<String, dynamic>());
        list.add(wallModel);
      }
    }
    return list;
  }
}