/// id : "33"
/// number : 100
/// money : 10
/// type : 0
/// status : 1
/// sort : 0
/// createdAt : 1711089106
/// updatedAt : 1711089106

class MineCoinDataEntity {
  MineCoinDataEntity({
    this.id,
    this.number,
    this.money,
    this.type,
    this.status,
    this.sort,
    this.createdAt,
    this.updatedAt,});

  MineCoinDataEntity.fromJson(dynamic json) {
    id = json['id'];
    number = json['number'];
    money = json['money'];
    type = json['type'];
    status = json['status'];
    sort = json['sort'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }
  String? id;
  num? number;
  num? money;
  num? type;
  num? status;
  num? sort;
  num? createdAt;
  num? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['number'] = number;
    map['money'] = money;
    map['type'] = type;
    map['status'] = status;
    map['sort'] = sort;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    return map;
  }

}