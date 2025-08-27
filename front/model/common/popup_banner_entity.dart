import 'package:encounter/res/dimens.dart';

import 'popup_entity.dart';

class PopupBannerEntity {
  List<PopupEntity> popupList;
  double width = 53.dw;
  double height = 0;

  PopupBannerEntity({required this.popupList}) {
    for (PopupEntity p in popupList) {
      int nw = int.tryParse(p.picW ?? "0") ?? 0;
      int nh = int.tryParse(p.picH ?? "0") ?? 0;
      if (nw != 0 && nh != 0) {
        double tempH = width / nw * nh;
        if (tempH > height) {
          height = tempH;
        }
      }
    }
  }
}
