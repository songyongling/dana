/// id : 6
/// name : "指定有效_未过期"
/// url : "https://danachat-other.s3.eu-central-1.amazonaws.com/uploads/1736150491786-gpif8p"
/// startAt : 1735660800000
/// endAt : 1738245892000
/// sort : 4
/// status : "SHORT_VALID"

class RoomBackgroundEntity {
  int? backgroundId;
  String? background;
  int? endTime;
  String? use;
  String? backgroundName;

  RoomBackgroundEntity(
      {this.backgroundId, this.background, this.endTime, this.use, this.backgroundName});

  RoomBackgroundEntity.fromJson(Map<String, dynamic> json) {
    backgroundId = json['backgroundId'];
    background = json['background'];
    endTime = json['endTime'];
    use = json['use'];
    backgroundName = json['backgroundName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['backgroundId'] = this.backgroundId;
    data['background'] = this.background;
    data['endTime'] = this.endTime;
    data['use'] = this.use;
    data['backgroundName'] = this.backgroundName;
    return data;
  }

}