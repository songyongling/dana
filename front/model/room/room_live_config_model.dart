class RoomLiveConfigModel {
  RoomLiveConfigModel({
      this.id, 
      this.rid, 
      this.labelId, 
      this.title, 
      this.desc, 
      this.ip, 
      this.createdAt, 
      this.updatedAt, 
      this.memo,});

  RoomLiveConfigModel.fromJson(dynamic json) {
    id = json['id'];
    rid = json['rid'];
    labelId = json['labelId'];
    title = json['title'];
    desc = json['desc'];
    ip = json['ip'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    memo = json['memo'];
  }
  int? id;
  String? rid;
  int? labelId;
  String? title;
  String? desc;
  String? ip;
  int? createdAt;
  int? updatedAt;
  String? memo;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['rid'] = rid;
    map['labelId'] = labelId;
    map['title'] = title;
    map['desc'] = desc;
    map['ip'] = ip;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    map['memo'] = memo;
    return map;
  }

}