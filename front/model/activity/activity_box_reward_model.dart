import 'package:encounter/language/local.dart';
import 'package:get/get.dart';

class ActivityBoxRewardModel {
  ActivityBoxRewardModel({
    this.id,
    this.groupKey,
    this.type,
    this.giftId,
    this.numOrDay,
    this.expand,
    this.channel,
    this.key,
    this.rankKey,
    this.name,
    this.resources,
    this.sort,
    this.uid,
    this.boxType,
    this.originalData,
    this.expandJson,
    this.p,
    this.worth,
    this.displayDimension,
    this.expandAsJson,
  });

  ActivityBoxRewardModel.fromJson(dynamic json) {
    id = json['id'];
    groupKey = json['groupKey'];
    type = json['type'];
    giftId = json['giftId'];
    numOrDay = json['numOrDay'];
    expand = json['expand'];
    channel = json['channel'];
    key = json['key'];
    rankKey = json['rankKey'];
    name = json['name'];
    resources = json['resources'];
    sort = json['sort'];
    uid = json['uid'];
    boxType = json['boxType'];
    originalData = json['originalData'];
    expandJson = json['expandJson'];
    p = json['p'];
    worth = json['worth'];
    expandAsJson = json['expandAsJson'];
    displayDimension = json["displayDimension"];
  }
  int? id;
  String? groupKey;

  ///type: 0 不中奖 1 金币, 2 头饰, 3 座驾, 4 VIP, 5 气泡 6 活动内部积分 7 个人名片 8礼物 -1 开屏展示 -2 定制礼物 -3 定制座驾 -4 靓号 -5 banner展示
  int? type;
  int? giftId;
  int? numOrDay;
  int? worth;
  String? expand;
  int? channel;
  String? key;
  String? rankKey;
  String? name;
  String? resources;
  int? sort;
  String? uid;
  String? displayDimension;

  ///正整数n topn  -1 最后一击， -2在线用户
  int? boxType;
  dynamic originalData;
  dynamic expandJson;
  int? p;
  dynamic expandAsJson;

  String getShowName() {
    String str = name ?? "";
    if (displayDimension == "coinValue") {
      str = "${worth ?? 0}";
    } else if (displayDimension == "days") {
      str = "${worth ?? 0} ${Local.days.tr}";
    }
    return str;
  }

  static List<ActivityBoxRewardModel> fromJsonArray(List<dynamic> data) {
    List<ActivityBoxRewardModel> list = [];
    for (var value in data) {
      if (value is Map) {
        var wallModel =
            ActivityBoxRewardModel.fromJson(value.cast<String, dynamic>());
        list.add(wallModel);
      }
    }
    return list;
  }
}
