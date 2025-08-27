import 'package:encounter/model/room/page/room_user_emotion_entity.dart';
import 'package:encounter/model/room/room_public_chat_info.dart';

class RoomEmjoPublicChatEntity {
  RoomEmjoPublicChatEntity(
      {this.msg,
        this.uid,
        this.finfo,
        this.tinfo});

  RoomEmjoPublicChatEntity.fromJson(dynamic json) {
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
  RoomUserEmotionEntity? msg;
  String? uid;
}
