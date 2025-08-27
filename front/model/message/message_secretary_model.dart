class MessageSecretaryModel {
  MessageSecretaryModel({
      this.messageType, 
      this.title, 
      this.content, 
      this.imgUrl, 
      this.skipType, 
      this.skipUrl,});

  MessageSecretaryModel.fromJson(dynamic json) {
    messageType = json['message_type'];
    title = json['title'];
    content = json['content'];
    imgUrl = json['imgUrl'];
    skipType = json["skipType"] is int? "${json['skipType']}": json['skipType'];
    skipUrl = json['skipUrl'];
  }
  ///message_type 1文本 2图文
  int? messageType;
  String? title;
  String? content;
  String? imgUrl;
  ///skipType 1 网页 2房间 3不跳转
  String? skipType;
  String? skipUrl;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message_type'] = messageType;
    map['title'] = title;
    map['content'] = content;
    map['imgUrl'] = imgUrl;
    map['skipType'] = skipType;
    map['skipUrl'] = skipUrl;
    return map;
  }

}