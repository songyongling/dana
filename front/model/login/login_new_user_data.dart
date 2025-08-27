class LoginNewUserData {
  LoginNewUserData({
    this.status,
    this.nicknames,
    this.headimgs,});

  LoginNewUserData.fromJson(dynamic json) {
    status = json['status'];
    nicknames = json['nicknames'] != null ? json['nicknames'].cast<String>() : [];
    headimgs = json['headimgs'] != null ? json['headimgs'].cast<String>() : [];
  }
  num? status;
  List<String>? nicknames;
  List<String>? headimgs;
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['nicknames'] = nicknames;
    map['headimgs'] = headimgs;
    return map;
  }

}
