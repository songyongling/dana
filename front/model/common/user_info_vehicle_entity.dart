import 'dart:convert';

class UserInfoVehicleEntity {
  String? uid;
  int? did;
  String? title;
  Body? body;
  int? type;
  int? status;
  int? endTime;
  int? createdAt;
  int? updatedAt;
  int? days;
  UserInfoVehicleEntity(
      {this.uid,
        this.did,
        this.title,
        this.body,
        this.type,
        this.status,
        this.endTime,
        this.createdAt,
        this.updatedAt,
        this.days});

  UserInfoVehicleEntity.fromJson(Map<String, dynamic> json) {
    uid = json['uid'];
    did = json['did'];
    title = json['title'];
    if(json['body'] != null) {
      Map<String, dynamic> de = jsonDecode(json['body']);
      body = new Body.fromJson(de);
    }
    // body = json['body'] != null ? new Body.fromJson(json['body']) : null;
    type = json['type'];
    status = json['status'];
    endTime = json['endTime'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    days = json['days'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uid'] = this.uid;
    data['did'] = this.did;
    data['title'] = this.title;
    if (this.body != null) {
      data['body'] = this.body!.toJson();
    }
    data['type'] = this.type;
    data['status'] = this.status;
    data['endTime'] = this.endTime;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['days'] = this.days;
    return data;
  }
}

class Body {
  String? intro;
  String? url;
  String? mp4url;
  String? welcome;

  Body({this.intro, this.url, this.mp4url, this.welcome});

  Body.fromJson(Map<String, dynamic> json) {
    intro = json['intro'];
    url = json['url'];
    mp4url = json['mp4url'];
    welcome = json['welcome'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['intro'] = this.intro;
    data['url'] = this.url;
    data['mp4url'] = this.mp4url;
    data['welcome'] = this.welcome;
    return data;
  }
}