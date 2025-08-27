import 'package:dio/dio.dart' as hh;
import 'package:encounter/model/moments/moments_detail_entity.dart';
import 'package:encounter/utils/stream_utils.dart';
import 'package:get/get.dart';

import '../../http/http_utils.dart';
import '../../http/request_api.dart';
import '../../model/moments/moments_list_entity.dart';
import '../../page/tab/logic/tab_moments_logic.dart';
import '../moments_dao.dart';

class MomentsDaoImpl extends MomentsDao {
  factory MomentsDaoImpl() => _singleton;

  static MomentsDaoImpl get instance => MomentsDaoImpl();

  static final MomentsDaoImpl _singleton = MomentsDaoImpl._();

  MomentsDaoImpl._();

  @override
  void momentsList(String act, String tuid, String page,
      {NetSuccessCallback<MomentsListEntity>? onSuccess,
      NetErrorCallback? onError}) {
    var formData = {'act': act, "tuid": tuid, "page": page};
    DioUtils.instance.requestNetwork(Method.get, RequestApi.momentsList,
        queryParameters: formData, onSuccess: (res) {
      MomentsListEntity momentsListEntity = MomentsListEntity.fromJson(res);
      onSuccess?.call(momentsListEntity);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void momentsThumbDown(String id,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    var formData = hh.FormData.fromMap({'id': id});
    DioUtils.instance.requestNetwork(Method.post, RequestApi.momentsThumbCancel,
        params: formData, onSuccess: (res) {
      if (Get.isRegistered<TabMomentsLogic>(tag: "hot")) {
        Get.find<TabMomentsLogic>(tag: "hot").refreshZan(id, "0");
      }
      if (Get.isRegistered<TabMomentsLogic>(tag: "follow")) {
        Get.find<TabMomentsLogic>(tag: "follow").refreshZan(id, "0");
      }

      ///刷新动态取消点赞
      Map map = {"id": id};
      StreamUtils().sendStreamSubscription(StreamT.moments_down, content: map);

      onSuccess?.call(true);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void momentsThumbUp(String id,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    var formData = hh.FormData.fromMap({'id': id});
    DioUtils.instance.requestNetwork(Method.post, RequestApi.momentsThumb,
        params: formData, onSuccess: (res) {
      if (Get.isRegistered<TabMomentsLogic>(tag: "hot")) {
        Get.find<TabMomentsLogic>(tag: "hot").refreshZan(id, "1");
      }
      if (Get.isRegistered<TabMomentsLogic>(tag: "follow")) {
        Get.find<TabMomentsLogic>(tag: "follow").refreshZan(id, "1");
      }

      ///刷新动态点赞
      Map map = {"id": id};
      StreamUtils().sendStreamSubscription(StreamT.moments_up, content: map);

      onSuccess?.call(true);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }
}
