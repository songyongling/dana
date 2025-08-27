
import '../http/http_utils.dart';

abstract class MessageDao {
  ///获取im token
  /// URL: '/api/v1/momentsmessage/imaction/initsig'; //获取imtoken
  /// - 参数【queryParameters-路径参数类型】：无
  /// - 请求方式：GET
  /// - 返回值：String
  /// - 调用时机：
  ///     1. IM初始化时，获取用户的IM令牌
  void getIMToken(
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});
}
