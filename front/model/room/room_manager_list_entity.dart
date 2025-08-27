class RoomManagerListEntity {
  RoomManagerListEntity({
      this.total, 
      this.data, 
      this.page, 
      this.lastPage, 
      this.size,});

  RoomManagerListEntity.fromJson(dynamic json) {
    total = json['total'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(RoomManagerList.fromJson(v));
      });
    }
    page = json['page'];
    lastPage = json['lastPage'];
    size = json['size'];
  }
  String? total;
  List<RoomManagerList>? data;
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

class RoomManagerList{
  RoomManagerList({
      this.uid, 
      this.danaId, 
      this.rid, 
      this.nickname,
      this.sort,
      this.avatar});

  RoomManagerList.fromJson(dynamic json) {
    uid = json['uid'];
    danaId = json['danaId'];
    rid = json['rid'];
    nickname = json['nickname'];
    avatar = json['avatar'];
    sort = json['sort'];
  }
  String? uid;
  String? danaId;
  String? rid;
  int? sort;
  String? nickname;
  String? avatar;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['uid'] = uid;
    map['danaId'] = danaId;
    map['rid'] = rid;
    map['nickname'] = nickname;
    map['avatar'] = avatar;
    map['sort'] = sort;
    return map;
  }

  static List<RoomManagerList> fromJsonArray(List<dynamic> data) {
    List<RoomManagerList> list = [];
    for (var value in data) {
      if (value is Map) {
        var wallModel = RoomManagerList.fromJson(value.cast<String, dynamic>());
        list.add(wallModel);
      }
    }
    return list;
  }

}