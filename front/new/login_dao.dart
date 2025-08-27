import 'package:encounter/model/login/login_phone_model.dart';

import '../http/http_utils.dart';
import '../model/login/login_new_user_data.dart';

abstract class LoginDao {
  ///邮箱验证码登录
  /// URL: '/api/v1/account/session/captcha/emailapp/login'; //login
  /// - 参数【queryParameters-路径参数类型】：
  ///     username: 邮箱，类型String
  ///     code: 验证码，类型String
  /// - 请求方式：GET
  /// - 返回值：String【Token】
  /// - 调用时机：
  ///     1. 在登录页面选择邮箱登录。
  void loginByCode(String mobile, String code,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError});

  ///谷歌登录，oauth2，新版Apr 28 2025
  /// URL: '/api/v1/account/session/oauth/googleweb/login'; //login
  /// - 参数【queryParameters-路径参数类型】：
  ///     randomCode: 随机码，类型String 【目前只会传1，后端也可以不接收】
  ///     accessToken: 谷歌token，类型String
  /// - 请求方式：GET
  /// - 返回值：String【Token】
  /// - 调用时机：
  ///     1. 在登录页面选择谷歌登录。
  void loginByGoogleWeb(
      {required String randomCode,
      required String accessToken,
      NetSuccessCallback<bool>? onSuccess,
      NetErrorCallback? onError});

  ///退出登录
  /// URL: '/api/v1/account/session/logout'; //logout
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：POST
  /// - 返回值：bool【是否退出登录成功】
  /// - 调用时机：
  ///     1. 在设置页面选择退出登录。【后端需要清除临时token】
  void loginOut(
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError});

  ///是否是新人
  /// URL: '/api/v1/account/user/isNewUser'; //是否新用户
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：POST
  /// - 返回值：LoginNewUserData【是否新用户】
  /// {
//   "status": 1, // 0=老用户 1=新用户
// }
  /// - 调用时机：
  ///     1. 开屏页确定是否新用户从而跳转登录页或主页。
  ///     2. 登录完成后检测是否新用户，从而跳转到设置信息页面。
  void loginIsNewUser(
      {NetSuccessCallback<LoginNewUserData>? onSuccess,
      bool showToast = false,
      NetErrorCallback? onError});

  ///撤销注销
  /// URL: '/api/v1/account/user/revokeCancel'; //撤销注销
  /// - 参数【queryParameters-路径参数类型】：
  ///     account: 账号，类型String 【用户名】
  /// - 请求方式：POST
  /// - 返回值：bool【是否撤销注销成功】
  /// - 调用时机：
  ///     1. 在设置页面选择撤销注销。【正在撤销的审核期】
  void revokeCancel(String account,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError});

  ///手机发送验证码
  /// URL: '/api/v1/account/session/sms/captcha/send'; //sentCodeByPhone
  /// - 参数【queryParameters-路径参数类型】：
  ///     phone: 手机号，类型String
  ///     type: 类型，类型String【1登录 2忘记密码】
  ///     deviceId: 设备ID，类型String
  /// - 请求方式：POST
  /// - 返回值：int【1有密码 0无密码】
  /// - 调用时机：
  ///     1. 在登录页面选择手机号登录。
  ///     2. 在登录页面选择忘记密码。
  void sendMobileCode(String phone, String type,
      {NetSuccessCallback<int>? onSuccess, NetErrorCallback? onError});

  ///密码登录
  /// URL: '/api/v1/account/session/pwd/captcha/login'; //login
  /// - 参数【queryParameters-路径参数类型】：
  ///     phone: 手机号，类型String
  ///     password: 密码，类型String
  ///     deviceId: 设备ID，类型String
  /// - 请求方式：POST
  /// - 返回值：String【Token】
  /// - 调用时机：
  ///     1. 在登录页面选择密码登录。
  void loginByPassword(String phone, String password,
      {NetSuccessCallback<String?>? onSuccess, NetErrorCallback? onError});

  ///手机验证码校验登录【设置了密码就直接返回错误，要求密码登录】
  /// URL: '/api/v1/account/session/sms/captcha/login'; //smsLogin
  /// - 参数【queryParameters-路径参数类型】：
  ///     phone: 手机号，类型String
  ///     code: 验证码，类型String
  ///     deviceId: 设备ID，类型String
  /// - 请求方式：POST
  /// - 返回值：LoginPhoneModel【Token】
  /// {
//   "loginToken": "abc123xyz456",
//   "changePasswordToken": "def789uvw012"
// }
  /// - 调用时机：
  ///     1. 在登录页面选择手机号登录。【设置了密码就直接返回错误，要求密码登录】
  void smsLogin(String phone, String code,
      {NetSuccessCallback<LoginPhoneModel> onSuccess,
      NetErrorCallback? onError});

  ///密码设置【首次设置密码】
  /// URL: '/api/v1/account/session/pwd/update/login'; //pwdUpdateLogin
  /// - 参数【queryParameters-路径参数类型】：
  ///     phone: 手机号，类型String 【比如“852-88888888”】
  ///     changePasswordToken: 修改密码token，类型String
  ///     password: 密码，类型String
  ///     deviceId: 设备ID，类型String
  /// - 请求方式：POST
  /// - 返回值：int【是否设置密码成功，成功则返回1，否则直接返回错误提示】
  /// - 调用时机：
  ///     1. 登录之后首次设置密码。
  void pwdUpdateLogin(String phone, String password, String changePasswordToken,
      {NetSuccessCallback<int>? onSuccess, NetErrorCallback? onError});

  ///忘记密码
  /// URL: '/api/v1/account/session/pwd/update'; //pwdUpdate
  /// - 参数【queryParameters-路径参数类型】：
  ///     phone: 手机号，类型String 【比如“852-88888888”】
  ///     code: 验证码，类型String
  ///     password: 密码，类型String
  ///     deviceId: 设备ID，类型String
  /// - 请求方式：POST
  /// - 返回值：String【Token】
  /// - 调用时机：
  ///     1. 在登录页面选择忘记密码。
  void pwdUpdate(String phone, String code, String password,
      {NetSuccessCallback<String> onSuccess, NetErrorCallback? onError});
}
