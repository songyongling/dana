import 'package:encrypt/encrypt.dart';
import 'package:uuid/uuid.dart';

class RoomUserEmotionEntity {
  final String emotion;
  final String seat;
  int displaySeconds;
  int fps;
  bool? hadResult;
  int? repeatNum;
  int? repeatMaxNum;
  String? keyStr;
  String? resultImg;
  List? results;
  RoomUserEmotionEntity({
    Key? key,
    required this.emotion,
    required this.seat,
    this.displaySeconds = 0,
    this.fps = 30,
    this.keyStr,
    this.repeatNum,
    this.repeatMaxNum,
    this.hadResult = false,
    this.resultImg,
    this.results
  });
}
