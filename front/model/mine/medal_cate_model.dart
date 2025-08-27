class MedalCateModel {
  MedalCateModel({
      this.id, 
      this.name,});

  MedalCateModel.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
  }
  int? id;
  String? name;

  static List<MedalCateModel> fromJsonArray(List<dynamic> data) {
    List<MedalCateModel> list = [];
    for (var value in data) {
      if (value is Map) {
        var wallModel = MedalCateModel.fromJson(value.cast<String, dynamic>());
        list.add(wallModel);
      }
    }
    return list;
  }
}