import 'dart:ui';

import 'package:encounter/model/common/gift_entity.dart';
import 'package:encounter/model/room/room_send_gift_entity.dart';

class RoomImageAnimEntity {
  final Gift gift;
  final String? uid;

  const RoomImageAnimEntity({required this.gift, this.uid});
}


class RoomImageAnimItemEntity {
  final Gift gift;
  final String uid;
  final Offset end;
  final Offset began;
  final double scaleStart;
  final double scaleEnd;
  final int? index;
  final bool? isSelf;
  final RoomSendGiftEntity sendGift;
  final int time;
  const RoomImageAnimItemEntity({
    required this.gift,
    required this.sendGift,
    required this.uid,
    required this.began,
    required this.isSelf,
    required this.end,
    required this.time,
    this.index,
    required this.scaleStart,
    required this.scaleEnd,});
}
