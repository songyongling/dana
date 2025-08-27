import 'package:encounter/language/local.dart';
import 'package:encounter/model/room/room_public_chat_info.dart';
import 'package:encounter/utils/print_utils.dart';
import 'package:get/get.dart';

/// gift : {"num":"1","keep":"0","groupNum":"0","id":"610","allCoin":"6200"}
/// msg : "赠送"
/// limitLevel : "-1"
/// tinfo : {"uid":"200000064","role":"0","coinrank":"1","prop":[],"nickname":"无心的皮带","avatar":"https://s1.tjyuxi.xyz/2023-08-18/16-103ht1692348045034588924.png"}
/// finfo : {"uid":"200000051","role":"0","coinrank":"1","prop":["0"],"nickname":"我爱小师妹","avatar":"https://s1.tjyuxi.xyz/2023-08-18/16-103ht1692348055795168487.png"}

class RoomSendGiftEntity {
  RoomSendGiftEntity(
      {this.gift,
        this.msg,
        this.isall,
        this.limitLevel,
        this.tinfo,
        this.finfo,
        this.merge,
        this.reward,
        this.tinfoList,
        this.roomId});

  RoomSendGiftEntity.fromJson(dynamic json) {
    gift = json['gift'] != null ? SendGift.fromJson(json['gift']) : null;
    msg = json['msg'];
    limitLevel = json['limitLevel'];
    tinfo = json['tinfo'] != null ? RoomPublicChatInfo.fromJson(json['tinfo']) : null;
    finfo = json['finfo'] != null ? RoomPublicChatInfo.fromJson(json['finfo']) : null;
    if (json['reward'] != null) {
      reward = [];
      json['reward'].forEach((v) {
        reward?.add(Reward.fromJson(v));
      });
    }
    if (json['tinfoList'] != null) {
      tinfoList = [];
      json['tinfoList'].forEach((v) {
        tinfoList?.add(RoomPublicChatInfo.fromJson(v));
      });
    }
    roomId = json['roomId'];
    isall = json['isall'];
    merge = json['merge'];
  }

  SendGift? gift;
  String? msg;
  bool? merge;
  String? isall;
  String? limitLevel;
  RoomPublicChatInfo? tinfo;
  List<RoomPublicChatInfo>? tinfoList;
  RoomPublicChatInfo? finfo;
  List<Reward>? reward;
  String? roomId;

  String getTinfoListIdStr(){
    List<String> ids = [];
    for(RoomPublicChatInfo item in tinfoList ?? []){
      if((item.uid ?? "").isNotEmpty){
        ids.add(item.uid ?? "");
      }
    }
    return ids.join(",");
  }

  String receiveGiftName(){
    String name = tinfo?.nickname ?? '';
    var peopleList = tinfoList ?? [];
    if(peopleList.isNotEmpty){
      if(peopleList.length > 1){
        if(isall == "1"){
          name = Local.allMic.tr;
        }else{
          name = "${peopleList.length} ${Local.people.tr}";
        }
      }
    }
    return name;
  }
}


/// num : "1"
/// keep : "0"
/// groupNum : "0"
/// id : "610"
/// allCoin : "6200"

class SendGift {
  SendGift({
    this.num,
    this.keep,
    this.groupNum,
    this.id,
    this.allCoin,
  });

  SendGift.fromJson(dynamic json) {
    num = ("${json['num'] ?? "0"}").obs;
    keep = json['keep'];
    groupNum = json['groupNum'];
    id = json['id'];
    allCoin = json['allCoin'];
  }

  RxString? num;
  String? keep;
  String? groupNum;
  String? id;
  String? allCoin;
}

class Reward {
  Reward({
    this.id,
    this.multiply,
    this.typeId,
    this.nums,
    this.type,
    this.uuid,
    this.nickname,
    this.avatar,
    this.trigger,
    this.winDiamond,
    this.left = -1,
    this.rid,
    this.receiveName,
    this.isAll,
  });

  Reward.fromJson(dynamic json) {
    id = json['id'];
    isAll = json['isAll'];
    trigger = json['trigger'];
    nums = json['num'] ?? json['nums'];
    type = json['type'];
    winDiamond = json['winDiamond'];
    nickname = json['nickname'];
    avatar = json['avatar'];
    receiveName = json['receiveName'];
    rid = json['rid'];
    multiply = json['multiply'];
  }

  static List<Reward> fromJsonArray(List<dynamic> data) {
    List<Reward> list = [];
    for (var value in data) {
      if (value is Map) {
        var wallModel = Reward.fromJson(value.cast<String, dynamic>());
        list.add(wallModel);
      }
    }
    return list;
  }
  String? multiply;
  int? trigger;
  int? left;
  String? id;
  String? rid;
  String? nickname;
  String? avatar;
  String? nums;
  String? type;
  String? winDiamond;
  String? uuid;
  String? typeId;
  String? receiveName;
  String? isAll;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['multiply'] = multiply;
    map['id'] = id;
    map['isAll'] = isAll;
    map['num'] = nums;
    map['type'] = type;
    map['winDiamond'] = winDiamond;
    map['uuid'] = uuid;
    map['nickname'] = nickname;
    map['avatar'] = avatar;
    return map;
  }
}
