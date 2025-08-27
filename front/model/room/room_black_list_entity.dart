class RoomBlackListEntity {
  RoomBlackListEntity({
    this.total,
    this.data,
    this.page,
    this.lastPage,
    this.size,});

  RoomBlackListEntity.fromJson(dynamic json) {
    total = json['total'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(RoomBlackList.fromJson(v));
      });
    }
    page = json['page'];
    lastPage = json['lastPage'];
    size = json['size'];
  }
  String? total;
  List<RoomBlackList>? data;
  String? page;
  String? lastPage;
  String? size;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total'] = total;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    map['page'] = page;
    map['lastPage'] = lastPage;
    map['size'] = size;
    return map;
  }

}

class RoomBlackList{
  RoomBlackList({
    this.uid,
    this.optNickname,
    this.danaId,
    this.rid,
    this.nickname,
    this.createAt,
    this.avatar,});

  RoomBlackList.fromJson(dynamic json) {
    uid = json['uid'];
    danaId = json['danaId'];
    rid = json['rid'];
    optNickname = json['optNickname'];
    nickname = json['nickname'];
    avatar = json['avatar'];
    createAt = json['createAt'];
  }
  String? uid;
  String? optNickname;
  String? danaId;
  String? rid;
  String? nickname;
  String? avatar;
  int? createAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['uid'] = uid;
    map['danaId'] = danaId;
    map['rid'] = rid;
    map['nickname'] = nickname;
    map['avatar'] = avatar;
    map['createAt'] = createAt;
    return map;
  }

}