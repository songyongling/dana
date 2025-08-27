class RoomTypeItemModel {
  RoomTypeItemModel({
      this.name, 
      this.image,});

  RoomTypeItemModel.fromJson(dynamic json) {
    name = json['name'];
    image = json['image'];
  }
  String? name;
  String? image;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['image'] = image;
    return map;
  }

}