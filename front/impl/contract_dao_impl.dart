import 'package:common_utils/common_utils.dart';
import 'package:dio/dio.dart';
import 'package:encounter/http/http_utils.dart';

import '../../http/request_api.dart';
import '../../model/common/contract_list_entity.dart';
import '../contract_dao.dart';

class ContractDaoImpl extends ContractDao {
  factory ContractDaoImpl() => _singleton;

  static ContractDaoImpl get instance => ContractDaoImpl();

  static final ContractDaoImpl _singleton = ContractDaoImpl._();

  ContractDaoImpl._();

  @override
  void contractBind(String id,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var params = FormData.fromMap({"id": id});
    DioUtils.instance.requestNetwork(Method.post, RequestApi.contractBind,
        params: params, onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void contractBindRefuse(String id,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var params = FormData.fromMap({"id": id});
    DioUtils.instance.requestNetwork(Method.post, RequestApi.contractBindRefuse,
        params: params, onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void contractBindRemove(String uid, String oppositeUid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var params = FormData.fromMap({"uid": uid, "opposite_uid": oppositeUid});
    DioUtils.instance.requestNetwork(Method.post, RequestApi.contractBindRemove,
        params: params, onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void contractBindRemoveCheck(
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(
        Method.post, RequestApi.contractBindRemoveCheck, onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void contractMineList(
      {String uid = "",
      NetSuccessCallback<ContractListEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(
        Method.get,

        TextUtil.isEmpty(uid)
            ? RequestApi.contractMineList
            : "${RequestApi.contractMineList}?uid=${uid}", onSuccess: (res) {
      ContractListEntity contractListEntity = ContractListEntity.fromJson(res);
      onSuccess?.call(contractListEntity);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void contractSetting(String key, String value,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.post, RequestApi.contractSetting,
        params: {'key': key, "value": value}, onSuccess: (res) {
      onSuccess?.call(true);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void contractSettingList(
      {NetSuccessCallback<Map<String, dynamic>>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(
        Method.post, RequestApi.contractSettingList, onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void contractUnlock(
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.post, RequestApi.contractUnlock,
        onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }
}
