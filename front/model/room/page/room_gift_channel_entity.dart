import 'package:encounter/config/dana_manager.dart';
import 'package:encounter/model/common/gift_entity.dart';
import 'package:encounter/model/room/room_send_gift_entity.dart';
import 'package:encrypt/encrypt.dart';

class RoomGiftChannelEntity {
  RoomSendGiftEntity sendGift;
  final Gift gift;
  int duration;
  bool luck;
  bool? closeIng;
  VoidCallBack? closeBack;
  RoomGiftChannelEntity({
    Key? key,
    required this.sendGift,
    required this.gift,
    this.duration = 3,
    this.luck = false,
    this.closeIng = false,
    this.closeBack,
  });

  update(RoomSendGiftEntity sGift) {
    int num = int.tryParse(sendGift.gift?.num?.value ?? "0") ?? 0;
    int addNum = int.tryParse(sGift.gift?.num?.value ?? "0") ?? 0;
    sendGift.gift?.num?.value = (num + addNum).toString();
    duration = 3;
  }
}
