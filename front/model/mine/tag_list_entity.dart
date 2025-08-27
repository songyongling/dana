/// id : 1
/// pid : 0
/// tagName : "情感状态"
/// tagColor : "0xFFFFF1F1"
/// type : 1
/// createdAt : 0
/// updatedAt : 0

class TagListEntity {
  TagListEntity({num? id, String? tagName, String? tagColor, bool? selected}) {
    this.id = id;
    this.tagName = tagName;
    this.tagColor = tagColor;
    this.selected = selected;
  }

  TagListEntity.fromJson(dynamic json) {
    id = json['id'];
    tagName = json['tagName'];
    tagColor = json['tagColor'];
    selected = json['selected'];
  }

  num? id;
  String? tagName;
  String? tagColor;
  bool? selected;

  TagListEntity copyWith({
    num? id,
    String? tagName,
    String? tagColor,
    bool? selected,
  }) =>
      TagListEntity(
        id: id ?? this.id,
        tagName: tagName ?? this.tagName,
        tagColor: tagColor ?? this.tagColor,
        selected: selected ?? this.selected,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = this.id;
    map['tagName'] = this.tagName;
    map['tagColor'] = this.tagColor;
    map['selected'] = this.selected;
    return map;
  }
}
