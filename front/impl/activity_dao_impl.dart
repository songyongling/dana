import 'package:encounter/dao/activity_dao.dart';
import 'package:encounter/http/http_utils.dart';
import 'package:encounter/http/request_api.dart';
import 'package:encounter/model/activity/activity_box_model.dart';
import 'package:encounter/model/activity/activity_box_reward_model.dart';
import 'package:encounter/model/activity/cp_model.dart';
import 'package:encounter/utils/print_utils.dart';

class ActivityDaoImpl extends ActivityDao {
  factory ActivityDaoImpl() => _singleton;

  static ActivityDaoImpl get instance => ActivityDaoImpl();

  static final ActivityDaoImpl _singleton = ActivityDaoImpl._();

  ActivityDaoImpl._();

  @override
  void cpPage(String uid, int type,
      {NetSuccessCallback<List<CpModel>>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.cpPage,
        queryParameters: {"type": type, "uid": uid},
        showToast: false, onSuccess: (res) {
      List<CpModel> list = [];
      try {
        list = CpModel.fromJsonArray(res);
      } catch (e) {
        encounterPrint("catch $e");
      }
      onSuccess?.call(list);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void cpCancal(String otherUid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.cpCancel,
        queryParameters: {"otherUid": otherUid}, onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void boxGetReward(String rid, int lv, int? time,
      {NetSuccessCallback<List<ActivityBoxRewardModel>?>? onSuccess,
      NetErrorCallback? onError}) {
    var param = {
      "rid": rid,
      "lv": lv,
    };
    if (time != null) {
      param["time"] = time;
    }
    DioUtils.instance.requestNetwork(Method.get, RequestApi.boxGetReward,
        queryParameters: param, showToast: false, onSuccess: (res) {
      List<ActivityBoxRewardModel> list = [];
      try {
        list = ActivityBoxRewardModel.fromJsonArray(res);
      } catch (e) {}
      onSuccess?.call(list);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void boxGetNow(String rid,
      {NetSuccessCallback<ActivityBoxModel?>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.boxGetNow,
        showToast: false,
        queryParameters: {
          "rid": rid,
        }, onSuccess: (res) {
      ActivityBoxModel? model = ActivityBoxModel.fromJson(res);
      onSuccess?.call(model);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void boxGetDetail(String rid, int lv, int? time,
      {NetSuccessCallback<ActivityBoxModel?>? onSuccess,
      NetErrorCallback? onError}) {
    var param = {
      "rid": rid,
      "lv": lv,
    };
    if (time != null) {
      param["time"] = time;
    }
    DioUtils.instance.requestNetwork(Method.get, RequestApi.boxGetDetail,
        showToast: false, queryParameters: param, onSuccess: (res) {
      ActivityBoxModel? model;
      try {
        model = ActivityBoxModel.fromJson(res);
      } catch (e) {
        encounterPrint("$e");
      }
      onSuccess?.call(model);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void boxGetLast(String rid,
      {NetSuccessCallback<List<ActivityBoxModel>>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.boxGetLastOpen,
        showToast: false,
        queryParameters: {
          "rid": rid,
        }, onSuccess: (res) {
      List<ActivityBoxModel> list = [];
      try {
        list = ActivityBoxModel.fromJsonArray(res);
      } catch (e) {}
      onSuccess?.call(list);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void boxGetConfig(
      {NetSuccessCallback<List<ActivityBoxModel>?>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.boxGetConfig,
        showToast: false, queryParameters: {}, onSuccess: (res) {
      List<ActivityBoxModel> list = [];
      try {
        list = ActivityBoxModel.fromJsonArray(res);
      } catch (e) {}
      onSuccess?.call(list);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }
}
