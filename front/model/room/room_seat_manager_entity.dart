class RoomSeatManagerEntity {
  RoomSeatManagerEntity({
      this.list,});

  RoomSeatManagerEntity.fromJson(dynamic json) {
    if (json['list'] != null) {
      list = [];
      json['list'].forEach((v) {
        list?.add(RoomSingleSeatManagerEntity.fromJson(v));
      });
    }
  }
  List<RoomSingleSeatManagerEntity>? list;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (list != null) {
      map['list'] = list?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class RoomSingleSeatManagerEntity {
  RoomSingleSeatManagerEntity({
      this.id, 
      this.status,});

  RoomSingleSeatManagerEntity.fromJson(dynamic json) {
    id = json['id'];
    status = json['status'];
  }
  String? id;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['status'] = status;
    return map;
  }

}