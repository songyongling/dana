import 'package:encounter/config/dana_manager.dart';

class RoomBoomModel {
  RoomBoomModel({
      this.startLv, 
      this.endLv, 
      this.nickname, 
      this.lv, 
      this.startTime, 
      this.avatar, 
      this.endTime, 
      this.time,
      this.result,
      this.currentLv,
      this.currentTime,
      this.closeBack,
      this.rid,});

  RoomBoomModel.fromJson(dynamic json) {
    startLv = json['startLv'];
    endLv = json['endLv'];
    nickname = json['nickname'];
    lv = json['lv'] != null ? json['lv'].cast<int>() : [];
    startTime = json['startTime'];
    avatar = json['avatar'];
    endTime = json['endTime'];
    time = json['time'];
    rid = json['rid'];
    result = [];
    generateLevelTimeList();
  }
  int? startLv;
  int? currentLv;
  int? currentTime;
  int? endLv;
  String? nickname;
  List<int>? lv;
  int? startTime;
  String? avatar;
  int? endTime;
  int? time;
  VoidCallBack? closeBack;
  String? rid;
  List<RoomBoomTimeModel>? result = [];
  generateLevelTimeList() {
    var sLv = (startLv ?? 1);
    var eLv = (endLv ?? 1);
    var sTime = (startTime ?? 1);
    var eTime = (endTime ?? 1);
    var max = 6;
    if(result == null){
      result = [];
    }
    if(eLv >= sLv){
      if(sTime == eTime){
        for(int i = sLv;i<=eLv;i++){
          result!.add(RoomBoomTimeModel(currentLv: i, currentTime: sTime));
        }
      }
      else if(sTime < eTime){
        for(int i = sLv;i<=max;i++){
          result!.add(RoomBoomTimeModel(currentLv: i, currentTime: sTime));
        }
        if(eTime - sTime > 1){
          var times = eTime - sTime - 1;
          for(var i = 0;i<times;i++){
            for(int j = 1;j<=max;j++){
              result!.add(RoomBoomTimeModel(currentLv: j, currentTime: sTime + i + 1));
            }
          }
        }
        for(int i = 1;i<=eLv;i++){
          result!.add(RoomBoomTimeModel(currentLv: i, currentTime: eTime));
        }
      }
    }else{
      if(eTime > sTime){
        for(int i = sLv;i<=max;i++){
          result!.add(RoomBoomTimeModel(currentLv: i, currentTime: sTime));
        }
        if(eTime - sTime > 1){
          var times = eTime - sTime - 1;
          for(var i = 0;i<times;i++){
            for(int j = 1;j<=max;j++){
              result!.add(RoomBoomTimeModel(currentLv: j, currentTime: sTime + i + 1));
            }
          }
        }
        for(int i = 1;i<=eLv;i++){
          result!.add(RoomBoomTimeModel(currentLv: i, currentTime: eTime));
        }
      }
    }
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['startLv'] = startLv;
    map['endLv'] = endLv;
    map['nickname'] = nickname;
    map['lv'] = lv;
    map['startTime'] = startTime;
    map['avatar'] = avatar;
    map['endTime'] = endTime;
    map['time'] = time;
    map['rid'] = rid;
    return map;
  }

}

class RoomBoomTimeModel {
  RoomBoomTimeModel({
    required this.currentLv,
    required  this.currentTime,});
  final int currentTime;
  final int currentLv;
}