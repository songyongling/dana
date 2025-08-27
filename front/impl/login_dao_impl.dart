import 'dart:convert';
import 'dart:ffi';

import 'package:common_utils/common_utils.dart';
import 'package:dio/dio.dart';
import 'package:encounter/config/dana_manager.dart';
import 'package:encounter/config/sp_utils.dart';
import 'package:encounter/http/request_api.dart';
import 'package:encounter/model/login/login_new_user_data.dart';
import 'package:encounter/model/login/login_phone_model.dart';
import 'package:encounter/utils/toast_utils.dart';
import 'package:get/get.dart';

import '../../http/http_utils.dart';
import '../../language/local.dart';
import '../login_dao.dart';

class LoginDaoImpl extends LoginDao {
  factory LoginDaoImpl() => _singleton;

  static LoginDaoImpl get instance => LoginDaoImpl();

  static final LoginDaoImpl _singleton = LoginDaoImpl._();

  LoginDaoImpl._();

  @override
  void loginByCode(String mobile, String code,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(
        Method.get, RequestApi.loginByMailbox,
        systemType: "1",
        queryParameters: {
          "username":mobile,
          "code":code
        }, onSuccess: (res) {
          print('----------来了---token=$res');
        SpUtils().saveToken(res);
      onSuccess?.call(true);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void loginByGoogleState(int type,
      {NetSuccessCallback<String>? onSuccess, NetErrorCallback? onError}) {
    var url = RequestApi.loginByGoogleState;
    if(type == 0){
      url = RequestApi.loginByGoogleState;
    }
    else if(type == 1){
      url = RequestApi.loginByAppleState;
    }
    else if(type == 4){
      url = RequestApi.loginBySnapState;
    }
    DioUtils.instance.requestNetwork(
        Method.get,
        url,
        queryParameters: {},
        systemType: "1",
         onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void loginByGoogle(int type, String state, String code,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    var url = RequestApi.loginByGoogle;
    if(type == 0){
      url = RequestApi.loginByGoogle;
    }
    else if(type == 1){
      url = RequestApi.appleLogin;
    }
    else if(type == 4){
      url = RequestApi.snapLogin;
    }
    DioUtils.instance
        .requestNetwork(Method.get,
        url,
        queryParameters: {
          "state":state,
          "code":code,
        },
        onSuccess: (res) {
      SpUtils().saveToken(res);
      onSuccess?.call(true);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  /// 新版谷歌登录，添加一个json字段，登录类型是，数据是只包含一个access_token字段。
  @override
  void loginByGoogleWeb(
      {required String randomCode, required String accessToken,
        NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance
        .requestNetwork(Method.get,
        RequestApi.loginByGoogleWeb,
        queryParameters: {
          "json": json.encode({'access_token':accessToken}),
          'code': randomCode,
        },
        onSuccess: (res) {
      SpUtils().saveToken(res);
      onSuccess?.call(true);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void loginOut(
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.post, RequestApi.logout,
        onSuccess: (res) {}, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void loginIsNewUser(
      {NetSuccessCallback<LoginNewUserData>? onSuccess,
      bool showToast = false,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.post, RequestApi.isNewUser,
         showToast: showToast,
         onSuccess: (res) {
      LoginNewUserData loginNewUserData = LoginNewUserData.fromJson(res);
      onSuccess?.call(loginNewUserData);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void revokeCancel(String account,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.post, RequestApi.loginRevokeCancel,
         params: {'account': account}, onSuccess: (res) {
      ToastUtils.show(Local.opSuccess.tr);
      onSuccess?.call(true);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }


  @override
  void sendMobileCode(String phone,String type,
      {NetSuccessCallback<int>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(
        Method.post,
        RequestApi.sentCodeByPhone,
        systemType: "1",
        queryParameters: {
          "phone":phone,
          "type":type,
          "deviceId":DanaManager().deviceId ?? "",
        }, onSuccess: (res) {
       onSuccess?.call(res);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void loginByPassword(String phone,
      String password,
      {NetSuccessCallback<String?>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(
        Method.post, RequestApi.loginByPassword,
        systemType: "1",
        queryParameters: {
          "phone":phone,
          "password":password,
          "deviceId":DanaManager().deviceId ?? "",
        }, onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void smsLogin(String phone,String code,
      {NetSuccessCallback<LoginPhoneModel>? onSuccess, NetErrorCallback? onError}){
    DioUtils.instance.requestNetwork(
        Method.post, RequestApi.smsLogin,
        queryParameters: {
          "phone":phone,
          "code":code,
          "deviceId":DanaManager().deviceId ?? "",
        }, onSuccess: (res) {
          try{
            LoginPhoneModel phoneModel = LoginPhoneModel.fromJson(res);
            onSuccess?.call(phoneModel);
          }catch(e){
            onError?.call("666", e.toString());
          }
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  ///密码设置
  @override
  void pwdUpdateLogin(String phone,String password,
      String changePasswordToken,
      {NetSuccessCallback<int>? onSuccess, NetErrorCallback? onError}){
    DioUtils.instance.requestNetwork(
        Method.post, RequestApi.pwdUpdateLogin,
        systemType: "1",
        queryParameters: {
          "phone":phone,
          "changePasswordToken":changePasswordToken,
          "password":password,
          "deviceId":DanaManager().deviceId ?? "",
        }, onSuccess: (res) {
      onSuccess?.call(1);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  ///忘记密码
  @override
  void pwdUpdate(String phone,String code,String password,
      {NetSuccessCallback<String>? onSuccess, NetErrorCallback? onError}){
    DioUtils.instance.requestNetwork(
        Method.post, RequestApi.pwdUpdate,
        systemType: "1",
        queryParameters: {
          "phone":phone,
          "code":code,
          "password":password,
          "deviceId":DanaManager().deviceId ?? "",
        }, onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }
}
