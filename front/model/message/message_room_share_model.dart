class MessageRoomShareModel {
  MessageRoomShareModel({
      this.rid, 
      this.uid, 
      this.avatar, 
      this.nickname,});

  MessageRoomShareModel.fromJson(dynamic json) {
    rid = json['rid'];
    uid = json['uid'];
    avatar = json['avatar'];
    nickname = json['nickname'];
  }
  String? rid;
  String? uid;
  String? avatar;
  String? nickname;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['rid'] = rid;
    map['uid'] = uid;
    map['avatar'] = avatar;
    map['nickname'] = nickname;
    return map;
  }

}