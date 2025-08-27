class UserInfoGiftEntity {
  String? id;
  String? uid;
  int? propId;
  int? num;
  int? createdAt;
  int? updatedAt;

  UserInfoGiftEntity(
      {this.id,
        this.uid,
        this.propId,
        this.num,
        this.createdAt,
        this.updatedAt});

  UserInfoGiftEntity.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uid = json['uid'];
    propId = json['propId'];
    num = json['num'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['uid'] = this.uid;
    data['propId'] = this.propId;
    data['num'] = this.num;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
