import 'package:encrypt/encrypt.dart';

class RoomUserVolumeEntity {
  final String uid;
  int milliseconds;

  RoomUserVolumeEntity({
    Key? key,
    required this.uid,
    this.milliseconds = 0,
  });
}
