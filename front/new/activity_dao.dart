import 'package:encounter/http/http_utils.dart';

abstract class ActivityDao {
  ///boxGetReward
  ///URL：
  ///  "/api/v1/activity/box/getReward"; //getReward【boxGetLastOpen获取列表之后会去检测】
  ///- 参数【queryParameters-路径参数类型】：
  ///     rid: String 【房间房主用户ID】
  ///     lv: int 【等级】
  ///     time: int? 【时间】
  ///- 请求方式：GET
  ///- 返回值：List<ActivityBoxRewardModel>【奖励列表】
  ///[
  ///  {
  //   "id": 0,                       // 奖励ID
  //   "groupKey": "string",          // 分组键
  //   "type": 0,                     // 奖励类型(0不中奖 1金币 2头饰 3座驾 4VIP 5气泡 6活动积分 7个人名片 8礼物 -1开屏展示 -2定制礼物 -3定制座驾 -4靓号 -5banner展示)
  //   "giftId": 0,                   // 礼物ID(当type=8时使用)
  //   "numOrDay": 0,                 // 数量或天数
  //   "worth": 0,                    // 价值数值
  //   "expand": "string",            // 扩展字段
  //   "channel": 0,                  // 渠道标识
  //   "key": "string",               // 唯一键
  //   "rankKey": "string",           // 排名键
  //   "name": "string",              // 奖励名称
  //   "resources": "string",         // 资源路径
  //   "sort": 0,                     // 排序值
  //   "uid": "string",               // 用户ID
  //   "displayDimension": "string",  // 显示维度(coinValue:按金币值 days:按天数)
  //   "boxType": 0,                  // 宝箱类型(正整数n:topn -1:最后一击 -2:在线用户)
  //   "originalData": {},            // 原始数据(动态类型)
  //   "expandJson": {},              // 扩展JSON(动态类型)
  //   "p": 0,                        // 概率值
  //   "expandAsJson": {}             // 扩展数据JSON(动态类型)
  // }]
  ///- 调用时机
  ///    》调用这个接口之后会才会展示奖励弹窗，所以需要先调用boxGetLastOpen获取上一次奖励
  ///     1. 在房间页面获取奖励列表。
  ///     2. socket收到奖励消息后调用。
  ///     3. 点击宝箱后调用。
  void boxGetReward(String rid, int lv, int? time,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///boxGetNow[爆弹，特殊奖励]
  ///URL：
  ///  "/api/v1/activity/box/getNow"; //getNow
  ///- 参数【queryParameters-路径参数类型】：
  ///     rid: String 【房间房主用户ID】
  ///- 请求方式：GET
  ///- 返回值：ActivityBoxModel【当前宝箱信息】
  ///  {
  //   "id": 0,                       // 奖励ID
  //   "groupKey": "string",          // 分组键
  //   "type": 0,                     // 奖励类型(0不中奖 1金币 2头饰 3座驾 4VIP 5气泡 6活动积分 7个人名片 8礼物 -1开屏展示 -2定制礼物 -3定制座驾 -4靓号 -5banner展示)
  //   "giftId": 0,                   // 礼物ID(当type=8时使用)
  //   "numOrDay": 0,                 // 数量或天数
  //   "worth": 0,                    // 价值数值
  //   "expand": "string",            // 扩展字段
  //   "channel": 0,                  // 渠道标识
  //   "key": "string",               // 唯一键
  //   "rankKey": "string",           // 排名键
  //   "name": "string",              // 奖励名称
  //   "resources": "string",         // 资源路径
  //   "sort": 0,                     // 排序值
  //   "uid": "string",               // 用户ID
  //   "displayDimension": "string",  // 显示维度(coinValue:按金币值 days:按天数)
  //   "boxType": 0,                  // 宝箱类型(正整数n:topn -1:最后一击 -2:在线用户)
  //   "originalData": {},            // 原始数据(动态类型)
  //   "expandJson": {},              // 扩展JSON(动态类型)
  //   "p": 0,                        // 概率值
  //   "expandAsJson": {}             // 扩展数据JSON(动态类型)
  // }
  ///- 调用时机
  ///     1. 进入房间之后立刻调用一次。
  ///     2. 送完礼物之后如果触发爆弹，会通过socket发送信息给客户端，
  /// 客户端就会调这个接口查询爆弹信息且展示。【爆弹就是触发特殊奖励】
  void boxGetNow(String rid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///boxGetDetail
  ///URL：
  ///  "/api/v1/activity/box/getDetail"; //getDetail
  ///- 参数【queryParameters-路径参数类型】：
  ///     rid: String 【房间房主用户ID】
  ///     lv: int 【等级】
  ///     time: int? 【时间】
  ///- 请求方式：GET
  ///- 返回值：ActivityBoxModel
  ///{
//     "id": 0,                     // 宝箱ID
//     "lv": 0,                     // 等级
//     "exp": 0.0,                  // 经验值
//     "name": "string",            // 名称
//     "avatar": "string",          // 头像URL
//     "openUrl": "string",         // 打开状态的图片URL
//     "closeUrl": "string",        // 关闭状态的图片URL
//     "smallOpenUrl": "string",    // 小尺寸打开状态图片URL
//     "smallCloseUrl": "string",   // 小尺寸关闭状态图片URL
//     "sort": 0,                   // 排序值
//     "createTime": 0,             // 创建时间戳
//     "updateTime": 0,             // 更新时间戳
//     "opUid": "string",           // 操作人UID
//     "totalExp": 0.0,             // 总经验值
//     "time": 0,                   // 时间相关字段（具体含义根据业务）
//     "nowLv": 0,                  // 当前等级
//     "nowExp": 0.0,               // 当前经验
//     "nextLv": 0,                 // 下一等级

//     // 奖励列表
//     "rewardList": [
//
//         // ActivityBoxRewardModel字段
//       {
  //   "id": 0,                       // 奖励ID
  //   "groupKey": "string",          // 分组键
  //   "type": 0,                     // 奖励类型(0不中奖 1金币 2头饰 3座驾 4VIP 5气泡 6活动积分 7个人名片 8礼物 -1开屏展示 -2定制礼物 -3定制座驾 -4靓号 -5banner展示)
  //   "giftId": 0,                   // 礼物ID(当type=8时使用)
  //   "numOrDay": 0,                 // 数量或天数
  //   "worth": 0,                    // 价值数值
  //   "expand": "string",            // 扩展字段
  //   "channel": 0,                  // 渠道标识
  //   "key": "string",               // 唯一键
  //   "rankKey": "string",           // 排名键
  //   "name": "string",              // 奖励名称
  //   "resources": "string",         // 资源路径
  //   "sort": 0,                     // 排序值
  //   "uid": "string",               // 用户ID
  //   "displayDimension": "string",  // 显示维度(coinValue:按金币值 days:按天数)
  //   "boxType": 0,                  // 宝箱类型(正整数n:topn -1:最后一击 -2:在线用户)
  //   "originalData": {},            // 原始数据(动态类型)
  //   "expandJson": {},              // 扩展JSON(动态类型)
  //   "p": 0,                        // 概率值
  //   "expandAsJson": {}             // 扩展数据JSON(动态类型)
  // }
//     ],

//     // 排行榜
//     "rank": [
//       {
//         "uid": "string",         // 用户ID
//         "danaId": "string",     // Dana ID
//         "nickname": "string",   // 昵称
//         "avatar": "string",     // 头像
//         "country": "string",    // 国家
//         "sex": 0,                // 性别（0未知，1男，2女等）
//         "rank": 0,               // 排名
//         "score": 0.0,           // 分数
//         "sender": {},           // 发送者信息（动态类型）
//         "receiver": {},         // 接收者信息（动态类型）
//         "nobleLevel": 0          // 贵族等级
//       }
//     ]
//   }
// }
  ///- 调用时机
  ///     1. 点击宝箱查看那个爆弹的奖励详情需要调用。
  void boxGetDetail(String rid, int lv, int? time,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///boxGetLast【获取上一次奖励】
  ///URL：
  // "/api/v1/activity/box/getLastOpen"; //getLastOpen【房间页面初始化时会调用】
  ///- 参数【queryParameters-路径参数类型】：
  ///     ruid: String 【房间房主用户ID】
  ///- 请求方式：GET
  ///- 返回值：List<ActivityBoxModel>【上一次奖励】
  ///{
  // 活动宝箱模型
//   [{
//     "id": 0,                     // 宝箱ID
//     "lv": 0,                     // 等级
//     "exp": 0.0,                  // 经验值
//     "name": "string",            // 名称
//     "avatar": "string",          // 头像URL
//     "openUrl": "string",         // 打开状态的图片URL
//     "closeUrl": "string",        // 关闭状态的图片URL
//     "smallOpenUrl": "string",    // 小尺寸打开状态图片URL
//     "smallCloseUrl": "string",   // 小尺寸关闭状态图片URL
//     "sort": 0,                   // 排序值
//     "createTime": 0,             // 创建时间戳
//     "updateTime": 0,             // 更新时间戳
//     "opUid": "string",           // 操作人UID
//     "totalExp": 0.0,             // 总经验值
//     "time": 0,                   // 时间相关字段（具体含义根据业务）
//     "nowLv": 0,                  // 当前等级
//     "nowExp": 0.0,               // 当前经验
//     "nextLv": 0,                 // 下一等级

//     // 奖励列表
//     "rewardList": [
//
//         // ActivityBoxRewardModel字段
//       {
  //   "id": 0,                       // 奖励ID
  //   "groupKey": "string",          // 分组键
  //   "type": 0,                     // 奖励类型(0不中奖 1金币 2头饰 3座驾 4VIP 5气泡 6活动积分 7个人名片 8礼物 -1开屏展示 -2定制礼物 -3定制座驾 -4靓号 -5banner展示)
  //   "giftId": 0,                   // 礼物ID(当type=8时使用)
  //   "numOrDay": 0,                 // 数量或天数
  //   "worth": 0,                    // 价值数值
  //   "expand": "string",            // 扩展字段
  //   "channel": 0,                  // 渠道标识
  //   "key": "string",               // 唯一键
  //   "rankKey": "string",           // 排名键
  //   "name": "string",              // 奖励名称
  //   "resources": "string",         // 资源路径
  //   "sort": 0,                     // 排序值
  //   "uid": "string",               // 用户ID
  //   "displayDimension": "string",  // 显示维度(coinValue:按金币值 days:按天数)
  //   "boxType": 0,                  // 宝箱类型(正整数n:topn -1:最后一击 -2:在线用户)
  //   "originalData": {},            // 原始数据(动态类型)
  //   "expandJson": {},              // 扩展JSON(动态类型)
  //   "p": 0,                        // 概率值
  //   "expandAsJson": {}             // 扩展数据JSON(动态类型)
  // }
//     ],

//     // 排行榜
//     "rank": [
//       {
//         "uid": "string",         // 用户ID
//         "danaId": "string",     // Dana ID
//         "nickname": "string",   // 昵称
//         "avatar": "string",     // 头像
//         "country": "string",    // 国家
//         "sex": 0,                // 性别（0未知，1男，2女等）
//         "rank": 0,               // 排名
//         "score": 0.0,           // 分数
//         "sender": {},           // 发送者信息（动态类型）
//         "receiver": {},         // 接收者信息（动态类型）
//         "nobleLevel": 0          // 贵族等级
//       }
//     ]
//   }
// }]
  ///- 调用时机
  ///     1. 进入房间页面后获取上一次奖励。
  void boxGetLastOpen(String ruid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///boxGetConfig
  ///URL：
  ///  "/api/v1/activity/box/getConfig"; //boxGetConfig
  ///- 参数【queryParameters-路径参数类型】：
  ///- 请求方式：GET
  ///- 返回值：List<ActivityBoxModel>【宝箱配置列表】
  ///[{
  //   "id": 0,                       // 奖励ID
  //   "groupKey": "string",          // 分组键
  //   "type": 0,                     // 奖励类型(0不中奖 1金币 2头饰 3座驾 4VIP 5气泡 6活动积分 7个人名片 8礼物 -1开屏展示 -2定制礼物 -3定制座驾 -4靓号 -5banner展示)
  //   "giftId": 0,                   // 礼物ID(当type=8时使用)
  //   "numOrDay": 0,                 // 数量或天数
  //   "worth": 0,                    // 价值数值
  //   "expand": "string",            // 扩展字段
  //   "channel": 0,                  // 渠道标识
  //   "key": "string",               // 唯一键
  //   "rankKey": "string",           // 排名键
  //   "name": "string",              // 奖励名称
  //   "resources": "string",         // 资源路径
  //   "sort": 0,                     // 排序值
  //   "uid": "string",               // 用户ID
  //   "displayDimension": "string",  // 显示维度(coinValue:按金币值 days:按天数)
  //   "boxType": 0,                  // 宝箱类型(正整数n:topn -1:最后一击 -2:在线用户)
  //   "originalData": {},            // 原始数据(动态类型)
  //   "expandJson": {},              // 扩展JSON(动态类型)
  //   "p": 0,                        // 概率值
  //   "expandAsJson": {}             // 扩展数据JSON(动态类型)
  // }]
  ///- 调用时机
  ///     1. 进入房间页面后获取宝箱配置。
  void boxGetConfig({NetSuccessCallback? onSuccess, NetErrorCallback? onError});
}
