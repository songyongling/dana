class CpModel {
  CpModel({
    this.id,
    this.key,
    this.sendUid,
    this.sendAvatar,
    this.sendNickname,
    this.receiveUid,
    this.receiveAvatar,
    this.receiveNickname,
    this.num,
    this.createTime,
    this.updateTime,
    this.day,
    this.lv,
    this.url,
    this.nextLv,
    this.sendDanaId,
    this.receiveDanaId,
    this.nextTotalNum,
  });

  CpModel.fromJson(dynamic json) {
    id = json['id'];
    url = json['url'];
    key = json['key'];
    sendUid = json['sendUid'];
    sendAvatar = json['sendAvatar'];
    sendNickname = json['sendNickname'];
    receiveUid = json['receiveUid'];
    receiveAvatar = json['receiveAvatar'];
    receiveNickname = json['receiveNickname'];
    num = json['num'];
    createTime = json['createTime'];
    updateTime = json['updateTime'];
    day = json['day'];
    lv = json['lv'];
    nextLv = json['nextLv'];
    nextTotalNum = json['nextTotalNum'];
    sendDanaId = json['sendDanaId'];
    receiveDanaId = json['receiveDanaId'];
  }
  String? id;
  String? key;
  String? sendUid;
  String? sendAvatar;
  String? sendNickname;
  String? receiveUid;
  String? receiveAvatar;
  String? receiveAvatarFrame;
  String? sendAvatarFrame;
  String? receiveNickname;
  String? url;
  double? num;
  int? createTime;
  int? updateTime;
  int? day;
  int? lv;
  int? nextLv;
  double? nextTotalNum;
  String? sendDanaId;
  String? receiveDanaId;

  String? getSelfAvatar(String uid, {bool equal = true}) {
    if (receiveUid == uid) {
      return equal ? receiveAvatar : sendAvatar;
    }
    return !equal ? receiveAvatar : sendAvatar;
  }

  String? getSelfUid(String uid, {bool equal = true}) {
    if (receiveUid == uid) {
      return equal ? receiveUid : sendUid;
    }
    return !equal ? receiveUid : sendUid;
  }

  String? getSelfDanaId(String uid, {bool equal = true}) {
    if (receiveUid == uid) {
      return equal ? receiveDanaId : sendDanaId;
    }
    return !equal ? receiveDanaId : sendDanaId;
  }

  String? getSelfName(String uid, {bool equal = true}) {
    if (receiveUid == uid) {
      return equal ? receiveNickname : sendNickname;
    }
    return !equal ? receiveNickname : sendNickname;
  }

  static List<CpModel> fromJsonArray(List<dynamic> data) {
    List<CpModel> list = [];
    for (var value in data) {
      if (value is Map) {
        var wallModel = CpModel.fromJson(value.cast<String, dynamic>());
        list.add(wallModel);
      }
    }
    return list;
  }
}
