import 'package:encounter/model/room/room_public_chat_info.dart';

class RoomNormalPublicChatEntity {
  RoomNormalPublicChatEntity(
      {this.msg,
      this.uid,
      this.finfo,
      this.tinfo});

  RoomNormalPublicChatEntity.fromJson(dynamic json) {
    msg = json['msg'];
    uid = json['uid'];
    if (json['finfo'] != null) {
      finfo = RoomPublicChatInfo.fromJson(json['finfo']);
    }
    if (json['tinfo'] != null) {
      tinfo = RoomPublicChatInfo.fromJson(json['tinfo']);
    }
  }

  RoomPublicChatInfo? finfo;
  RoomPublicChatInfo? tinfo;
  String? msg;
  String? uid;
}
