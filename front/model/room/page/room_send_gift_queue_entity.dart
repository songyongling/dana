import 'package:encrypt/encrypt.dart';

class RoomSendGiftQueueEntity {
  final String giftId;
  final num giftPrice;
  final num count;
  final List<String> tidList;
  final List<String> seatList;
  final bool backpack;
  final bool isAllUser;

  const RoomSendGiftQueueEntity({
    Key? key,
    required this.giftId,
    required this.giftPrice,
    required this.count,
    required this.tidList,
    required this.seatList,
    required this.backpack,
    required this.isAllUser,
  });
}
