import 'package:encounter/model/activity/activity_box_reward_model.dart';

class ActivityBoxModel {
  ActivityBoxModel({
      this.id, 
      this.lv, 
      this.exp, 
      this.name, 
      this.openUrl,
      this.closeUrl,
      this.smallCloseUrl,
      this.smallOpenUrl,
      this.sort,
      this.createTime, 
      this.updateTime, 
      this.opUid, 
      this.rewardList,
      this.totalExp, 
      this.time,
      this.nextLv,
      this.nowExp,
      this.nowLv,
      this.avatar,
      this.rank,});

  ActivityBoxModel.fromJson(dynamic json) {
    if(json is Map){
      id = json['id'];
      avatar = json['avatar'];
      lv = json['lv'];
      exp = json['exp'];
      name = json['name'];
      openUrl = json['openUrl'];
      closeUrl = json['closeUrl'];
      smallCloseUrl = json['smallCloseUrl'];
      smallOpenUrl = json['smallOpenUrl'];
      sort = json['sort'];
      createTime = json['createTime'];
      updateTime = json['updateTime'];
      opUid = json['opUid'];
      totalExp = json['totalExp'];
      time = json['time'];
      if (json['rank'] != null) {
        rank = [];
        json['rank'].forEach((v) {
          rank?.add(ActivityBoxRankModel.fromJson(v));
        });
      }
      if (json['rewardList'] != null) {
        rewardList = [];
        json['rewardList'].forEach((v) {
          rewardList?.add(ActivityBoxRewardModel.fromJson(v));
        });
      }
      nowLv = json['nowLv'];
      nowExp = json['nowExp'];
      nextLv = json['nextLv'];
    }
  }
  int? id;
  int? lv;
  int? nowLv;
  int? nextLv;
  double? exp;
  double? nowExp;
  String? name;
  String? avatar;
  String? openUrl;
  String? closeUrl;
  String? smallOpenUrl;
  String? smallCloseUrl;
  int? sort;
  int? createTime;
  int? updateTime;
  String? opUid;
  List<ActivityBoxRewardModel>? rewardList;
  double? totalExp;
  int? time;
  List<ActivityBoxRankModel>? rank;

  static List<ActivityBoxModel> fromJsonArray(List<dynamic> data) {
    List<ActivityBoxModel> list = [];
    for (var value in data) {
      if (value is Map) {
        var wallModel = ActivityBoxModel.fromJson(value.cast<String, dynamic>());
        list.add(wallModel);
      }
    }
    return list;
  }
}

class ActivityBoxRankModel {
  ActivityBoxRankModel({
      this.uid, 
      this.danaId, 
      this.nickname, 
      this.avatar, 
      this.country, 
      this.sex, 
      this.rank, 
      this.score, 
      this.sender,
      this.nobleLevel,
      this.receiver,});

  ActivityBoxRankModel.fromJson(dynamic json) {
    uid = json['uid'];
    danaId = json['danaId'];
    nickname = json['nickname'];
    avatar = json['avatar'];
    country = json['country'];
    sex = json['sex'];
    rank = json['rank'];
    score = json['score'];
    sender = json['sender'];
    receiver = json['receiver'];
    nobleLevel = json['nobleLevel'];
  }
  String? uid;
  int? nobleLevel;
  String? danaId;
  String? nickname;
  String? avatar;
  String? country;
  int? sex;
  int? rank;
  double? score;
  dynamic sender;
  dynamic receiver;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['uid'] = uid;
    map['danaId'] = danaId;
    map['nickname'] = nickname;
    map['avatar'] = avatar;
    map['country'] = country;
    map['sex'] = sex;
    map['rank'] = rank;
    map['score'] = score;
    map['sender'] = sender;
    map['receiver'] = receiver;
    return map;
  }
}