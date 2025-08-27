import 'package:encounter/page/room/page/seats/room_single_seat.dart';
import 'package:encrypt/encrypt.dart';

class GiftBoxSendUserEntity {
  final String uid;
  final String avatar;
  final String nickname;
  final String? seat;

  const GiftBoxSendUserEntity({
    Key? key,
    required this.uid,
    required this.avatar,
    required this.nickname,
    this.seat,
  });

  ///是不是主持
  bool get isAnchor => seat == RoomSingleSeat.anchorSeat;

  ///是不是老板
  bool get isBoss => seat == RoomSingleSeat.bossSeat;
}
