import 'package:dio/dio.dart';
import 'package:encounter/dao/message_dao.dart';
import 'package:encounter/http/request_api.dart';
import 'package:encounter/model/message/cp_invite_info_entity.dart';
import 'package:encounter/model/message/message_chat_shortcut_entity.dart';
import 'package:encounter/model/message/message_init_entity.dart';
import 'package:encounter/model/message/message_interact_list_entity.dart';
import 'package:encounter/model/message/message_new_person_entity.dart';
import '../../http/http_utils.dart';
import '../../model/message/message_mengxin_entity.dart';

class MessageDaoImpl extends MessageDao {
  factory MessageDaoImpl() => _singleton;

  static MessageDaoImpl get instance => MessageDaoImpl();

  static final MessageDaoImpl _singleton = MessageDaoImpl._();

  MessageDaoImpl._();

  @override
  void getIMToken(String uid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    // todo 测试去掉
    var params = {'uid': uid};
    DioUtils().requestNetwork(Method.get, RequestApi.messageGetToken,
        queryParameters: params, onSuccess: onSuccess, onError: onError);
  }

  @override
  void getIMInit(String uid,
      {NetSuccessCallback<MessageInitEntity>? onSuccess,
      NetErrorCallback? onError}) {
    var params = {'uid': uid};
    DioUtils().requestNetwork(Method.get, RequestApi.messageInit,
        queryParameters: params, onSuccess: (res) {
      MessageInitEntity entity = MessageInitEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError,showToast: false);
  }

  @override
  void getSayHiList(int page,
      {NetSuccessCallback<MessageNewPersonEntity>? onSuccess,
      NetErrorCallback? onError}) {
    var params = {'page': page};
    DioUtils().requestNetwork(Method.post, RequestApi.sayHi, params: params,
        onSuccess: (res) {
      MessageNewPersonEntity entity = MessageNewPersonEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  @override
  void getInteractList(int page,
      {NetSuccessCallback<MessageInteractListEntity>? onSuccess,
      NetErrorCallback? onError}) {
    var params = {'page': page};
    DioUtils().requestNetwork(Method.post, RequestApi.interactList,
        params: params, onSuccess: (res) {
      MessageInteractListEntity entity =
          MessageInteractListEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  @override
  void getLatestInteractMsg(
      {NetSuccessCallback<Map<String, dynamic>>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.post, RequestApi.getLatestInteract,
        onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: onError);
  }

  @override
  void getSetRedEnvelope(String touid, String moneyCoin, String title,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var params = {"touid": touid, 'diamond': moneyCoin, "title": title};
    DioUtils().requestNetwork(Method.post, RequestApi.messageSetRedEnvelope,
        params: params, onSuccess: onSuccess, onError: onError);
  }

  @override
  void getRedEnvelopeReceive(num? redId,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var params = {'id': redId};
    DioUtils().requestNetwork(
        Method.post, RequestApi.messageGetRedEnvelopeReceive,
        params: params, onSuccess: onSuccess, onError: onError);
  }

  @override
  void postQuickSayDel(String id,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var params = {"id": id};
    DioUtils().requestNetwork(Method.post, RequestApi.messageImQuickSaySayDel,
        params: params, onSuccess: onSuccess, onError: onError);
  }

  @override
  void postQuickSayInit(String type,
      {NetSuccessCallback<List<MessageChatShortcutEntity>>? onSuccess,
      NetErrorCallback? onError}) {
    var params = FormData.fromMap({"type": type});
    DioUtils().requestNetwork(Method.post, RequestApi.messageImQuickSayInit,
        params: params, onSuccess: (res) {
      List<MessageChatShortcutEntity> result =
          List<MessageChatShortcutEntity>.from(
              res.map((x) => MessageChatShortcutEntity.fromJson(x)));
      onSuccess?.call(result);
    }, onError: onError);
  }

  @override
  void postQuickSaySave(String type, String msg,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var params = FormData.fromMap({"type": type, "msg": msg});
    DioUtils().requestNetwork(Method.post, RequestApi.messageImQuickSaySaySave,
        params: params, onSuccess: onSuccess, onError: onError);
  }

  @override
  void getRelationshipApplyInfo(String id,
      {NetSuccessCallback<CpInviteInfoEntity>? onSuccess,
      NetErrorCallback? onError}) {
    Map<String, dynamic> params = {'id': id};
    DioUtils().requestNetwork(Method.get, RequestApi.getRelationshipApplyInfo,
        queryParameters: params, onSuccess: (res) {
      CpInviteInfoEntity entity = CpInviteInfoEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  @override
  void getNewUser(num? sex,
      {NetSuccessCallback<List<MessageMengxinEntity>>? onSuccess,
        NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.post, RequestApi.getNewUser,
        params: {'sex': sex==1?2:1}, onSuccess: (res) {
          List<MessageMengxinEntity> list = [];
          res?.forEach((item){
            list.add(MessageMengxinEntity.fromJson(item));
          });
          onSuccess?.call(list);
        }, onError: onError);
  }

  @override
  void messageEnablePublicChat(String rid,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}){
    DioUtils().requestNetwork(Method.get,
        RequestApi.messageEnablePublicChat,
        showToast: false,
        queryParameters: {'rid': rid}, onSuccess: (res) {
          onSuccess?.call(res ?? false);
        }, onError: onError);
  }

  @override
  void messageEnableMessageChat(String otherUid,
      {NetSuccessCallback<int?>? onSuccess, NetErrorCallback? onError}){
    DioUtils().requestNetwork(Method.get,
        showToast: false,
        RequestApi.messageEnableMessageChat,
        queryParameters: {'otherUid': otherUid}, onSuccess: (res) {
          onSuccess?.call(res);
        }, onError: onError);
  }

}
