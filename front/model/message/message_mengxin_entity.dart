/// id : 64
/// userId : "200000064"
/// username : "514164510@qq.com"
/// nickname : "无心的皮带"
/// email : "514164510@qq.com"
/// avatar : "https://s1.tjyuxi.xyz/2023-08-18/16-103ht1692348045034588924.png"
/// sex : 1
/// birthday : ""
/// status : 1
/// origin : "emailapp"
/// desc : ""
/// createdAt : 1720431503860
/// updatedAt : 0

class MessageMengxinEntity {
  MessageMengxinEntity({
      this.id, 
      this.userId, 
      this.username, 
      this.nickname, 
      this.email, 
      this.avatar, 
      this.sex, 
      this.birthday, 
      this.status, 
      this.origin, 
      this.desc, 
      this.createdAt, 
      this.updatedAt,});

  MessageMengxinEntity.fromJson(dynamic json) {
    id = json['id'];
    userId = json['userId'];
    username = json['username'];
    nickname = json['nickname'];
    email = json['email'];
    avatar = json['avatar'];
    sex = json['sex'];
    birthday = json['birthday'];
    status = json['status'];
    origin = json['origin'];
    desc = json['desc'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }
  num? id;
  String? userId;
  String? username;
  String? nickname;
  String? email;
  String? avatar;
  num? sex;
  String? birthday;
  num? status;
  String? origin;
  String? desc;
  num? createdAt;
  num? updatedAt;
MessageMengxinEntity copyWith({  num? id,
  String? userId,
  String? username,
  String? nickname,
  String? email,
  String? avatar,
  num? sex,
  String? birthday,
  num? status,
  String? origin,
  String? desc,
  num? createdAt,
  num? updatedAt,
}) => MessageMengxinEntity(  id: id ?? this.id,
  userId: userId ?? this.userId,
  username: username ?? this.username,
  nickname: nickname ?? this.nickname,
  email: email ?? this.email,
  avatar: avatar ?? this.avatar,
  sex: sex ?? this.sex,
  birthday: birthday ?? this.birthday,
  status: status ?? this.status,
  origin: origin ?? this.origin,
  desc: desc ?? this.desc,
  createdAt: createdAt ?? this.createdAt,
  updatedAt: updatedAt ?? this.updatedAt,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['userId'] = userId;
    map['username'] = username;
    map['nickname'] = nickname;
    map['email'] = email;
    map['avatar'] = avatar;
    map['sex'] = sex;
    map['birthday'] = birthday;
    map['status'] = status;
    map['origin'] = origin;
    map['desc'] = desc;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    return map;
  }

}