class MedalModel {
  MedalModel({
      this.uid, 
      this.medalId, 
      this.endTime, 
      this.wearStatus, 
      this.createTime, 
      this.updateTime, 
      this.day, 
      this.select, 
      this.selectIndex, 
      this.id, 
      this.groupId, 
      this.name, 
      this.needValue, 
      this.pic, 
      this.state, 
      this.sort, 
      this.description, 
      this.list, 
      this.groupName, 
      this.groupType, 
      this.groupLevelSwitch, 
      this.groupLevelSource, 
      this.groupState, 
      this.groupSort, 
      this.groupDescription, 
      this.userState,
      this.skipUrl,
      this.obtainTime,
      this.nowValue,
      this.smallPic,
      this.dpic,});

  MedalModel.fromJson(dynamic json) {
    uid = json['uid'];
    medalId = json['medalId'];
    endTime = json['endTime'];
    wearStatus = json['wearStatus'];
    createTime = json['createTime'];
    updateTime = json['updateTime'];
    day = json['day'];
    select = json['select'];
    selectIndex = json['selectIndex'];
    id = json['id'];
    groupId = json['groupId'];
    name = json['name'];
    needValue = json['needValue'];
    pic = json['pic'];
    state = json['state'];
    sort = json['sort'];
    description = json['description'];
    if (json['list'] != null) {
      list = [];
      json['list'].forEach((v) {
        list?.add(MedalModel.fromJson(v));
      });
    }
    groupName = json['groupName'];
    groupType = json['groupType'];
    groupLevelSwitch = json['groupLevelSwitch'];
    groupLevelSource = json['groupLevelSource'];
    groupState = json['groupState'];
    groupSort = json['groupSort'];
    groupDescription = json['groupDescription'];
    userState = json['userState'];
    dpic = json['dpic'];
    smallPic = json['smallPic'] ?? json['pic'];
    skipUrl = json['skipUrl'];
    obtainTime = json['obtainTime'];
    nowValue = json['nowValue'];
  }
  String? uid;
  int? medalId;
  int? endTime;
  int? wearStatus;
  int? createTime;
  int? obtainTime;
  int? updateTime;
  int? day;
  bool? select;
  int? selectIndex;
  int? id;
  int? groupId;
  String? name;
  double? needValue;
  double? nowValue;
  String? pic;
  ///可见
  int? state;
  int? sort;
  String? description;
  List<MedalModel>? list;
  String? groupName;
  int? groupType;
  int? groupLevelSwitch;
  int? groupLevelSource;
  int? groupState;
  int? groupSort;
  String? groupDescription;
  ///拥有
  int? userState;
  String? dpic;
  String? smallPic;
  String? skipUrl;

  MedalModel? bestMedal(){
    MedalModel? medal;
    var selectIndex = -1;
    for(int i = 0;i<(list ?? []).length;i++){
      var item = (list ?? [])[i];
      if(item.userState == 1){
        selectIndex = i;
      }
    }
    if(selectIndex>=0){
      medal = (list ?? [])[selectIndex];
    }
    return medal;
  }

  static List<MedalModel> fromJsonArray(List<dynamic> data) {
    List<MedalModel> list = [];
    for (var value in data) {
      if (value is Map) {
        var wallModel = MedalModel.fromJson(value.cast<String, dynamic>());
        list.add(wallModel);
      }
    }
    return list;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data["pic"] = pic;
    data["smallPic"] = smallPic;
    data["dpic"] = dpic;
    data["id"] = id;
    return data;
  }
}