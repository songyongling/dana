import 'package:encrypt/encrypt.dart';

enum RoomFuncType {
  pk,
  publicChat,
  // blacklist,
  lock,
  music,
  clearIntegral,
  setting,
  clearPublicChat,
  hi,
  gift,
  mute,
  report,
  turnOff,
  seatTag,
  roomType,
  theme,
  reward,
  checkMic,
}

class RoomFuncEntity {
  final String title;
  final String icon;
  final RoomFuncType type;

  const RoomFuncEntity({
    Key? key,
    required this.title,
    required this.icon,
    required this.type,
  });
}

enum RoomEmjoType {
  dice,
  rps,
  luck
}

class RoomEmjoEntity {
  final String title;
  final String icon;
  final String? gif;
  final List<String>? results;
  final RoomEmjoType type;
  const RoomEmjoEntity({
    Key? key,
    required this.title,
    required this.icon,
    required this.type,
    this.results,
    this.gif,
  });
}
