import 'package:encounter/common/emotion_writing_toolbar/emotion_text_span_builder.dart';
import 'package:encounter/model/room/room_normal_public_chat_entity.dart';
import 'package:encounter/model/room/room_public_chat_info.dart';
import 'package:encounter/model/room/room_send_gift_entity.dart';
import 'package:encounter/res/dimens.dart';
import 'package:encrypt/encrypt.dart';

class RoomPublicChatEntity<T> {
  final String typeId;
  final T data;
  RoomPublicChatInfo? finfo;
  String? fInfoMsg;
  int? timestamp;
  String? specialMsg;
  String? messageBubble;

  RoomPublicChatEntity({
    Key? key,
    required this.typeId,
    required this.data,
    this.specialMsg,
    this.timestamp,
    this.messageBubble,
  }) {
    timestamp = DateTime.now().millisecondsSinceEpoch;
    if (data is RoomNormalPublicChatEntity) {
      finfo = (data as RoomNormalPublicChatEntity).finfo;
    } else if (data is RoomSendGiftEntity) {
      finfo = (data as RoomSendGiftEntity).finfo;
    }
    if (finfo?.uid != null) {
      // int nobleLevel = (finfo?.nobleLevel?? 0).toInt();
      // String color = "0xffffffff";
      // switch (nobleLevel) {
      //   case 4:
      //     color = "0xff32D57B,0xff32D57B";
      //     break;
      //   case 5:
      //     color = "0xff658EF9,0xff658EF9";
      //     break;
      //   case 6:
      //     color = "0xffF49141,0xffF49141";
      //     break;
      //   case 7:
      //     color = "0xffE25D58,0xffE25D58";
      //     break;
      //   case 8:
      //     color = "0xffF5A625,0xffF5A625";
      //     break;
      // }
      // fInfoMsg = EmotionNetImageText.getText(
      //       finfo?.avatar ?? "",
      //       width: 17.dw,
      //       height: 17.dw,
      //       radius: 99.dw,
      //     ) +
      //     (color.contains(",")
      //         ? EmotionGradientText.getText("${finfo?.nickname ?? ""} ",
      //             colors: color)
      //         : EmotionSpecialText.getText("${finfo?.nickname ?? ""} ",
      //             color: color)) +
      //     EmotionWealthLevelText.getText('${finfo?.wealthLevel ??0}',
      //         height: 15.dw) +
      //     (nobleLevel > 0
      //         ? EmotionNobleLevelText.getText(
      //             nobleLevel.toString(),
      //             height: 25.dw,
      //           )
      //         : "");
    }
  }
}
