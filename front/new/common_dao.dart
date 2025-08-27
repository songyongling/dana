import 'package:encounter/model/common/dana_config_model.dart';
import 'package:encounter/model/common/dress_entity.dart';
import 'package:encounter/model/common/gift_entity.dart';
import 'package:encounter/model/common/user_info_agency_info.dart';
import 'package:encounter/model/common/user_info_count.dart';
import 'package:encounter/model/common/user_info_gift_entity.dart';
import 'package:encounter/model/common/user_info_vehicle_entity.dart';
import 'package:encounter/model/room/tab_room_banner_entity.dart';

import '../http/http_utils.dart';
import '../model/common/repost_list_entity.dart';
import '../model/common/user_info_data.dart';

abstract class CommonDao {
  ///获取用户信息
  void getUserInfo(
      {NetSuccessCallback<UserInfoData>? onSuccess, NetErrorCallback? onError});

  ///设置用户信息【注册过程】
  /// - URL: '/api/v1/account/user/setUserInfo'
  /// - 参数【queryParameters-路径参数类型】：
  ///     nickname: 昵称，类型String
  ///     desc: 个人简介，类型String
  ///     sex: 性别，类型String
  ///     birthday: 生日，类型String
  ///     headImg: 头像，类型String
  /// - 请求方式：POST
  /// - 返回值：bool【是否更新成功】
  /// - 调用时机：
  ///     1. 注册之后设置用户信息
  void setUserInfo(
      {String nickname,
      String desc,
      String sex,
      String birthday,
      String? headImg,
      NetSuccessCallback<bool>? onSuccess,
      NetErrorCallback? onError});

  /// 更新用户信息【登录后点击头像进入】
  /// - URL: '/api/v1/account/user/updateUserInfo'
  /// - 参数【queryParameters-路径参数类型】：
  ///     nickname: 昵称，类型String
  ///     desc: 个人简介，类型String
  ///     sex: 性别，类型String
  ///     birthday: 生日，类型String
  ///     headImg: 头像，类型String
  /// - 请求方式：POST
  /// - 返回值：bool【是否更新成功】
  /// - 调用时机：
  ///     1. 登录后个人中心点击头像进入修改资料页面【可能只改某项】
  void updateUserInfo(
      {String nickname,
      String desc,
      String sex,
      String birthday,
      String? headImg,
      NetSuccessCallback<bool>? onSuccess,
      NetErrorCallback? onError});

  /// 发送验证码【邮箱】
  /// - URL: '/api/v1/account/session/captcha/emailapp/send'
  /// - 参数【queryParameters-路径参数类型】：
  ///     username: 邮箱，类型String
  /// - 请求方式：GET
  /// - 返回值：bool【是否发送成功】
  /// - 调用时机：
  ///     1. 注册验证码
  ///     2. 重置密码
  ///     3. 找回用户名
  ///     4. 已绑定手机号快捷验证
  ///     5. 注销账户验证码
  void sentCode(String mobile,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError});

  ///图片上传sts获取(客户端区分目录，主题ID: 100; 头像 101; 海报 102; 房间背景,104 动态图片 ,105 照片墙)
  /// - URL: '/api/v1/party/oss/getSts'
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GEt
  /// - 返回值：Map<String, dynamic>【sts信息】
  /// {
  // 	"accessKeyId": "",
  // 	"accessKeySecret": "",
  // 	"bucketName": "",
  // 	"durationSeconds": 0,
  // 	"endPoint": "",
  // 	"expiration": "",
  // 	"securityToken": ""
  // },
// accessKeyId	访问密钥 ID	string
// accessKeySecret	访问密钥	string
// bucketName	桶名	string
// durationSeconds	Token 有效期。单位：秒	integer(int64)
// endPoint	endPoint	string
// expiration	Token 到期失效时间（UTC 时间）	string
// securityToken	安全令牌	string
  /// - 调用时机：
  ///     1. 上传头像
  ///     2. 上传房间背景
  ///     3. 上传房间海报
  ///     4. 上传房间照片墙
  ///     5. 上传动态图片
  ///     6. 上传照片墙
  ///     7. 上传身份证图片
  void getSts(
      {NetSuccessCallback<Map<String, dynamic>>? onSuccess,
      NetErrorCallback? onError});

  ///获取礼物配置
  /// - URL: '/api/v1/props/giftConfig/update/v2'
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GET
  /// - 返回值：GiftEntity【礼物配置】
  //   {
//   "categories": [
//     {
//       "id": "category_id_1",
//       "name": "Category Name 1"
//     },
//     {
//       "id": "category_id_2",
//       "name": "Category Name 2"
//     }
//   ],
//   "configs": [
//     {
//       "id": "gift_id_1",
//       "cid": "category_id_1",
//       "title": "Gift Title",
//       "type": "gift_type",
//       "price": "100",
//       "isShow": 1,
//       "sort": 1,
//       "pic1x": {
//         "url": "https://example.com/image1x.png",
//         "width": "100",
//         "height": "100"
//       },
//       "pic2x": {
//         "url": "https://example.com/image2x.png",
//         "width": "200",
//         "height": "200"
//       },
//       "animation": "animation_url",
//       "smallIcon": ["icon1.png", "icon2.png"],
//       "labelImg": "label_image_url",
//       "labelH5Url": "h5_label_url",
//       "combo": 1,
//       "weekGift": true,
//       "giftOpenNobleLevel": "1",
//       "giftOpenLevel": "5",
//       "giftStartTime": "2023-01-01",
//       "giftEndTime": "2023-12-31",
//       "total": 100
//     }
//   ]
// }
  /// - 调用时机：
  ///     1. 进入房间获取礼物列表。
  /// 2. 登录之后获取配置去预加载图片和动画视频资源。
  void getGiftUpdate(
      {NetSuccessCallback<GiftEntity>? onSuccess, NetErrorCallback? onError});

  ///获取装扮,获取装饰配置【头像框列表】
  /// - URL: '/api/v1/props/dress/getDressConfigLists/v2'
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GET
  /// - 返回值：Dress【装扮配置】
  // {
//   "cars": [
//     {
//       "id": "dress1_1",
//       "fusion": "fusion_value",
//       "url": "https://example.com/dress1.png",
//       "mp4": "https://example.com/dress1.mp4",
//       "pointNineUrl": "https://example.com/dress1_pointnine.png",
//       "rtype": "type1"
//     },
//     {
//       "id": "dress1_2",
//       "fusion": "fusion_value2",
//       "url": "https://example.com/dress2.png",
//       "mp4": null,
//       "pointNineUrl": null,
//       "rtype": "type2"
//     }
//   ],
//   "avatars": [
//     {
//       "id": "avatar1",
//       "fusion": "avatar_fusion",
//       "url": "https://example.com/avatar.png",
//       "mp4": null,
//       "pointNineUrl": null,
//       "rtype": "avatar_type"
//     }
//   ],
//   "chatBubbles": [
//     {
//       "id": "bubble1",
//       "fusion": "bubble_fusion",
//       "url": "https://example.com/bubble.png",
//       "mp4": null,
//       "pointNineUrl": null,
//       "rtype": "bubble_type"
//     }
//   ],
//   "effects": [
//     {
//       "id": "effect1",
//       "fusion": "effect_fusion",
//       "url": "https://example.com/effect.png",
//       "mp4": "https://example.com/effect.mp4",
//       "pointNineUrl": null,
//       "rtype": "effect_type"
//     }
//   ],
//   "waves": [
//     {
//       "id": "wave1",
//       "fusion": "wave_fusion",
//       "url": "https://example.com/wave.png",
//       "mp4": null,
//       "pointNineUrl": null,
//       "rtype": "wave_type"
//     }
//   ]
// }
  /// - 调用时机：
  ///     1. 进入房间获取装扮列表。
  ///     2. 登录之后获取配置去预加载图片和动画视频资源。
  /// - 备注
  // 1座驾 2头像框 3聊天气泡 4入场动效 5声波 6标签 7称号
  void getDressUpdate(
      {NetSuccessCallback<DressEntity>? onSuccess, NetErrorCallback? onError});

  ///获取钻石列表
  /// URL:
  // '/api/v1/payment/products/apple/list'; //内购商品配置接口[ios专用]
  // '/api/v1/payment/products/google/list'; //内购商品配置接口【安卓专用】
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GET
  /// - 返回值：List<MineProductEntity>【钻石列表】
  // [{
//   "id": "product123",
//   "description": "This is a product description",
//   "currency": "USD",
//   "price": "19.99",
//   "name": "Premium Package",
//   "diamond": "1000"
// }]
  /// - 调用时机：
  ///     1. 充值时需要显示商品列表，方便调用内购。
  void getDiamondList(
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///关注（取消关注）
  /// - URL: '/api/v1/account/concern/update'
  /// - 参数【data-表单参数类型】：
  ///     toUid: 关注用户ID，类型String
  ///     status: 要设置为的关注状态，类型String [1或0]，1就是去关注
  /// - 请求方式：POST
  /// - 返回值：bool【是否关注/取消关注成功】
  /// - 调用时机：
  ///     1. 关注/取消关注用户[在用户详情页]
  ///     2. 关注/取消关注用户[房间里面点击主播或观众头像打开对话框]
  void followUid(String toUid, String status,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError});

  ///举报列表
  /// - URL: '/api/v1/complaint/getReasonList'
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GET
  /// - 返回值：List<RepostListEntity>【举报列表】
  // ["色情低俗","政治敏感","广告欺诈","骚扰谩骂","其他"]
  /// - 调用时机：
  ///     1. 举报时需要显示举报列表，方便调用举报。
  void getReportList(
      {NetSuccessCallback<RepostListEntity>? onSuccess,
      NetErrorCallback? onError});

  ///举报
  /// - URL: '/api/v1/party/popup/inform'
  /// - 参数【data-表单参数类型】：
  ///     reason: 举报原因，类型String
  ///     content: 举报内容，类型String
  ///     data_id: 举报数据ID，类型String 【比如用户id】
  ///     pic: 举报图片，类型String
  /// - 请求方式：POST
  /// - 返回值：String【举报成功】
  /// - 调用时机：
  ///     1. 举报时需要调用举报接口。
  void reportAdd(String reason, String content, String dataId, String pic,
      {NetSuccessCallback<String>? onSuccess, NetErrorCallback? onError});

  ///增加访客
  /// - URL: '/api/v1/account/concern/visitor'
  /// - 参数【data-表单参数类型】：
  ///     tuid: 被访问者的用户ID，类型String
  /// - 请求方式：POST
  /// - 返回值：bool【是否增加访客成功】
  /// - 调用时机：
  ///     1. 进入他人主页时需要增加访客记录。【打开别人的用户详情立刻调用】
  void visitorAdd(String tuid,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError});

  ///用户资料详情页【他人主页】
  /// - URL: '/api/v1/account/user/getRoomUserDetail'
  /// - 参数【data-表单提交数据类型】：
  ///     tuid: 被访问者的用户ID，类型String
  /// - 请求方式：POST
  /// - 返回值：OtherInfoEntity【资料详情】
  /// {
//   "uid": "123456",
//   "danaId": "dana123",
//   "nickname": "UserNickname",
//   "avatar": "https://example.com/avatar.jpg",
//   "status": 1,
//   "coinall": 1000,
//   "coinrank": "10",
//   "level": 5,
//   "beautyUid": "beauty123",
//   "birthday": "1990-01-01",
//   "age": 33,
//   "sex": 1,
//   "score": 5000,
//   "nobleLevel": 3,
//   "nobleLevelName": "Duke",
//   "wealthLevel": 2,
//   "wealthThisLevelNum": 500,
//   "wealthThisLevelStartNum": 400,
//   "wealthNextLevelNum": 1000,
//   "charmLevel": 4,
//   "isNewBie": 0,
//   "integral": 200,
//   "headImgNormal": "https://example.com/head_normal.jpg",
//   "headImg": "https://example.com/head.jpg",
//   "desc": "User description",
//   "coin": 500,
//   "diamond": 200,
//   "nextLevelNum": 1000,
//   "avatarFrameDressConfigId": 123,
//   "bubbleDressConfigId": 456,
//   "thisLevelNum": 500,
//   "rankLevel": 3,
//   "userUsedAvatarFrame": "https://example.com/frame.png",
//   "userUsedAvatarFrameMp4": "https://example.com/frame.mp4",
//   "titleFrame": "https://example.com/title.png",
//   "userType": 1,
//   "fansNum": 1000,
//   "followNum": 500,
//   "visitorNum": 2000,
//   "pure": 1,
//   "payUrl": "https://payment.example.com",
//   "constellation": "Aries",
//   "beautyAccountInfo": {
//     "beautyId": "beauty123",
//     "beautyName": "BeautyName"
//   },
//   "authType": 1,
//   "isGuildMember": 1,
//   "isOfficialAccount": 1,
//   "nobleLevelEndTime": "2025-12-31",
//   "realNameType": 1,
//   "showRelationshipCard": 1,
//   "hiddenRelationship": 0,
//   "luckyCoin": 50,
//   "authenticationType": 2,
//   "inRuid": "in123",
//   "userStatus": 1,
//   "isBlack": 0,
//   "isConcern": 1,
//   "imgs": [
//     "https://example.com/img1.jpg",
//     "https://example.com/img2.jpg"
//   ],
//   "imgsSmall": [
//     "https://example.com/img1_small.jpg",
//     "https://example.com/img2_small.jpg"
//   ],
//   "tags": [
//     {
//       "tagId": 1,
//       "tagName": "VIP"
//     }
//   ],
//   "giftWall": {
//     "wallId": 1,
//     "wallName": "Premium"
//   },
//   "roomTitle": "My Awesome Room",
//   "poster": "https://example.com/poster.jpg",
//   "affiliatedGuildName": "Elite Guild",
//   "giftHailTotalNum": 10,
//   "giftHailCompleteNum": 5,
//   "userUsedDesignationFrame": "https://example.com/designation.png",
//   "country": "United States",
//   "countryIcon": "https://example.com/us_flag.png",
//   "countryCode": "US",
//   "initRoom": true,
//   "role": "2",
//   "userUsedVisitingCardFrame": "https://example.com/visiting_card.png",
//   "visitingCardConfigId": 789,
//   "medals": [
//     {
//       "medalId": 1,
//       "medalName": "Gold Medal"
//     }
//   ],
//   "titles": [
//     {
//       "titleId": 1,
//       "titleName": "Champion"
//     }
//   ],
//   "medalNum": 5,
//   "showMedals": [
//     {
//       "medalId": 2,
//       "medalName": "Silver Medal"
//     }
//   ]
// }
  /// - 调用时机：
  ///     1. 进入他人主页时需要获取资料详情。
  void getRoomUserDetail(String uid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///资料访客数量
  /// - URL: '/api/v1/account/concern/getUserProfileCount'
  /// - 参数【queryParameters-路径参数类型】：
  ///     uid: 被访问者的用户ID，类型String
  /// - 请求方式：GET
  /// - 返回值：UserInfoCount【资料访客数量】
  // {
//   "visitor": 1500,
//   "fans": 3200,
//   "send": 4500,
//   "recived": 7800
// }
  /// - 调用时机：
  ///     1. 进入他人主页时需要获取资料访客数量。
  void getUserInfoCount(String uid,
      {NetSuccessCallback<UserInfoCount>? onSuccess,
      NetErrorCallback? onError});

  ///资料 公会信息
  /// - URL: '/api/v1/guild/info/getGuildInfoByUserId'
  /// - 参数【queryParameters-路径参数类型】：
  ///     uid: 被访问者的用户ID，类型String
  /// - 请求方式：GET
  /// - 返回值：UserInfoAgencyInfo【公会信息】【如果没有工会则直接返回空】
  // {
//   "id": 12345, //【公会ID，唯一，不可修改，不可自定义】
//   "danaId": "agency123", //【公会DanaID，相当于用户名，可以自己定义，只能英文或数字，不能重复】
//   "name": "Star Agency", //【公会名称，随时修改，支持任何语言】
//   "cover": "https://example.com/agency_cover.jpg", //【公会封面】
//   "masterId": "user789", //【公会管理员ID】
//   "createAt": 1672531200,
//   "members": 150,
//   "countryIcon": "https://example.com/country_flag.png",
//   "master": true
// }
  /// - 调用时机：
  ///     1. 进入他人主页时需要获取对方的公会信息。
  void getUserInfoAgencyInfo(String uid,
      {NetSuccessCallback<UserInfoAgencyInfo>? onSuccess,
      NetErrorCallback? onError});

  ///获取对方的座驾信息
  /// URL: '/api/v1/props/dress/findUserVehicle'
  /// - 参数【queryParameters-路径参数类型】：
  ///     uid: 被访问者的用户ID，类型String
  /// - 请求方式：GET
  /// - 返回值：List<UserInfoVehicleEntity>【座驾列表】
  /// [{
//   "uid": "user123",
//   "did": 456,
//   "title": "Premium Vehicle",
//   "body": {
//     "intro": "This is a luxury vehicle",
//     "url": "https://example.com/vehicle.jpg",
//     "mp4url": "https://example.com/vehicle.mp4",
//     "welcome": "Welcome to your premium ride"
//   },
//   "type": 1,
//   "status": 2,
//   "endTime": 1672531200,
//   "createdAt": 1640995200,
//   "updatedAt": 1643673600,
//   "days": 30
// }
  /// ]
  /// - 调用时机：
  ///     1. 进入他人主页时需要获取对方的座驾列表。
  void getUserVehicle(String uid,
      {NetSuccessCallback<List<UserInfoVehicleEntity>>? onSuccess,
      NetErrorCallback? onError});

  ///获取对方的头像框[头饰]
  /// URL: '/api/v1/props/dress/findUserHeadwear'
  /// - 参数【queryParameters-路径参数类型】：
  ///     uid: 被访问者的用户ID，类型String
  /// - 请求方式：GET
  /// - 返回值：List<UserInfoVehicleEntity>【头像框列表，跟上面的座驾列表一样】
  /// - 调用时机：
  ///     1. 进入他人主页时需要获取对方的头像框列表。
  void getUserHeadwear(String uid,
      {NetSuccessCallback<List<UserInfoVehicleEntity>>? onSuccess,
      NetErrorCallback? onError});

  /// 礼物墙【查看此用户收到的礼物记录】
  /// Url: '/api/v1/props/giftWall/getGiftWallByUserId'
  /// - 参数【queryParameters-路径参数类型】：
  ///     uid: 被访问者的用户ID，类型String
  /// - 请求方式：GET
  /// - 返回值：List<UserInfoGiftEntity>【礼物列表】
  /// [{
//   "id": "gift123",
//   "uid": "user456",
//   "propId": 789,
//   "num": 5,
//   "createdAt": 1672531200,
//   "updatedAt": 1672617600
// }]
  /// - 调用时机：
  ///     1. 进入他人主页时需要获取对方收到的礼物列表。
  void getUserGift(String uid,
      {NetSuccessCallback<List<UserInfoGiftEntity>>? onSuccess,
      NetErrorCallback? onError});

  /// 判断在房间【判断对方是否在房间】
  /// URL: '/api/v1/room/action/checkInRoom'
  /// - 参数【queryParameters-路径参数类型】：
  ///     uid: 被访问者的用户ID，类型String
  /// - 请求方式：GET
  /// - 返回值：String【房间ID】
  /// - 调用时机：
  ///     1. 进入他人主页时需要判断对方是否在房间。【如果对方在房间，则需要获取房间ID】
  ///     方便知道对方在哪个房间，方便进入房间。
  void checkInRoom(String uid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///装扮列表
  /// URL: '/api/v1/props/dress/get'
  /// - 参数【queryParameters-路径参数类型】：
  ///     type: 类型，类型int【1.enter【进场座驾】, 2.userFrame【头像框】, 3.chatFrame【聊天气泡】, 4.wave【声波】, 5.others【其他】】
  /// - 请求方式：GET
  /// - 返回值：List<DressDataEntity>【装扮列表】
  /// [{
  /// uid : "104"
  /// did : 20
  /// title : "好东西"
  /// body : "{\"intro\":\"\",\"url\":\"https:\\/\\/s1.tjyuxi.xyz\\/dev\\/2024-04-23\\/16-103ht1713861407680545822.png\",\"mp4url\":\"https:\\/\\/s1.tjyuxi.xyz\\/dev\\/2024-04-23\\/16-103ht1713861403043160202.svga\",\"fusion\":\"0\",\"welcome\":\"\"}"
  /// type : 1
  /// status : 1
  /// endTime : 1819468923874
  /// updatedAt : 1719483072349
  /// days : 1157
  /// bodyDto : {"intro":"","url":"https://s1.tjyuxi.xyz/dev/2024-04-23/16-103ht1713861407680545822.png","mp4url":"https://s1.tjyuxi.xyz/dev/2024-04-23/16-103ht1713861403043160202.svga","fusion":"0","welcome":"","days":0}
  /// }]
  /// - 调用时机：
  ///     1. 个人中心点击背包获取可以装扮的内容。
  void decorationList(num type,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///装扮兑换
  /// URL: '/api/v1/props/dress/convert'
  /// - 参数【data-表单参数类型】：
  ///     did: 装扮ID，类型String
  /// - 请求方式：POST
  /// - 返回值：num【消耗的钻石数量】
  /// - 调用时机：
  ///     1. 个人中心-装饰对话框，使用钻石兑换装扮。
  void decorationGet(String type,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///获取金币信息[当前用户剩余的金币数和钻石数]【刷新用户钱包信息】
  ///URL: '/api/v1/props/userWall/getGoldInfo'
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GET
  /// - 返回值：
  /// {
//   "coinTotal": 1000, // 剩余金币数量
//   "diamondTotal": 500, // 剩余钻石数量
//   "proxyUser": true // 是否是代理用户 [就是可以卖金币的商户，就是一个记录标记]
// }
  /// - 调用时机：
  ///     1. 个人中心-钱包页面，获取金币信息。【刷新用户钱包信息】
  ///     2. 进入房间，获取金币信息。【刷新用户钱包信息】
  ///     3. 充值之后，获取金币信息。【刷新用户钱包信息】
  ///     4. 兑换之前，获取金币信息，查看是否足够
  void getGoldInfo({NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 内购创建订单【原生支付】
  /// URL: '/api/v1/payment/order/apple/create'; //订单创建【给iOS用的】
  /// URL: '/api/v1/payment/order/google/create'; //订单创建【给安卓用的】
  /// - 参数【data-表单参数类型】：
  ///     goodsId: 商品ID，类型String
  ///     goodsType: 商品类型，类型int【1.金币 2.钻石】【客户端会永远传递1给服务端】
  /// - 请求方式：POST
  /// - 返回值：String【订单ID】
  /// - 调用时机：
  ///     1. 调用内购充值时需要创建订单。【内购充值】
  void orderCreate(String goodsId, String goodsType,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///订单校验【内购校验】
  ///URL: '/api/v1/payment/order/apple/verify'; //订单验证【给iOS用的】
  ///URL: '/api/v1/payment/order/google/verify'; //订单验证【给安卓用的】
  /// - 参数【data-表单参数类型】：
  ///     orderId: 订单ID，类型String【订单ID】
  ///     goodsId: 商品ID，类型String【商品ID】
  ///     purchaseToken: 购买令牌，类型String【购买令牌，苹果是transaction.transactionReceipt】
  ///     purchaseId: 购买ID，类型String【购买ID，苹果是transaction.transactionIdentifier】
  /// - 请求方式：POST
  /// - 返回值：bool【是否校验成功】
  /// - 调用时机：
  ///     1. 调用内购充值后需要校验订单，让服务端发放金币。【内购充值】【内购校验】
  void orderVerify(
      String orderId, String goodsId, String purchaseToken, String purchaseId,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 黑名单(添加和移除)
  /// URL: '/api/v1/account/black/update'
  /// - 参数【data-表单参数类型】：
  ///     tuid: 被访问者的用户ID，类型String
  ///     type: 类型，类型String【1.添加 2.移除】
  /// - 请求方式：POST
  /// - 返回值：bool【是否添加/移除成功】
  /// - 调用时机：
  ///     1. 添加黑名单时需要调用。【添加黑名单】
  ///     2. 移除黑名单时需要调用。【移除黑名单】
  void blackUpdate(String tuid, String type,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 金币兑换钻石接口【具体比例可以根据配置来】
  /// URL: '/api/v1/props/userWall/setCoinExchangeDiamond'
  /// - 参数【data-表单参数类型】：
  ///     diamond: 输入的钻石数量，类型String
  /// - 请求方式：POST
  /// - 返回值：bool【是否兑换成功】
  /// - 调用时机：
  ///     1. 金币兑换钻石时需要调用。
  void diamondExchange(String diamond,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// Helipay 提现接口【后续可能会转为人工提现，优先级低，最多也只是提交下申请】
  /// URL: '/api/v1/payment/payout/apply/helipay'
  /// - 参数【data-表单参数类型】：
  ///     username: 用户名，类型String
  ///     idcard: 身份证号，类型String
  ///     bankName: 银行名称，类型String
  ///     bankNo: 银行卡号，类型String
  ///     bankProvince: 银行所在省份，类型String
  ///     bankCity: 银行所在城市，类型String
  ///     mobile: 手机号，类型String
  ///     amount: 提现金额，类型String
  ///     currency: 币种，类型String【默认USD】
  /// - 请求方式：POST
  /// - 返回值：bool【是否提现成功】
  /// - 调用时机：
  ///     1. 从“我的”点击提现申请进入申请提现。【提现申请】
  void payoutsCoin(
      String username,
      String idcard,
      String bankName,
      String bankNo,
      String bankProvince,
      String bankCity,
      String mobile,
      String amount,
      {NetSuccessCallback? onSuccess,
      NetErrorCallback? onError});

  /// 弹窗系统【房间banner】
  /// URL: '/api/v1/party/popup/getList'
  /// - 参数【queryParameters-路径参数类型】：
  ///     rid: 房间ID，类型String【如果为空，则获取所有弹窗】
  /// - 请求方式：GET
  /// - 返回值：List<PopupEntity>【弹窗列表】
  /// [{id : "16"
  /// title : "扭蛋"
  /// identify : "raffle"
  /// platform : ["1","2"]
  /// packages : ["com.gxnn.shell"]
  /// position : "1"
  /// pic : "https://s1.huanting.top/dev/2024-01-23/16-103ht1706000067373955026.png"
  /// picW : "100"
  /// picH : "100"
  /// url : "https://dev-h5.huanting.top/game/eggGame"
  /// popupType : "2"
  /// channel : null
// }]
  /// - 调用时机：
  ///     1. 进入房间时需要获取弹窗列表。【banner轮播图列表】
  void getPopupList(
      {String? rid, NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 版本升级
  /// URL: '/api/v1/party/version/detect'; //版本更新
  /// - 参数【queryParameters-路径参数类型】：
  ///     version: 版本号，类型String
  ///     channel: 渠道，类型String 【android 或者 ios】
  /// - 请求方式：Get
  /// - 返回值：Map<String, dynamic>
  // {
//   "ver": "1.2.3",
//   "url": "https://example.com/update",
//   "body": "New version available with bug fixes",
//   "publishStatus": "1", //  1线上版本  2审核中 3强制 4建议
//   "channel": "All" // 【包含All,Android,IOS】
// }
  /// - 调用时机：
  ///     1. 登录之后，获取版本升级信息，方便提示版本更新。
  void appUpdate(String version, String channel,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 获取表情包
  /// URL: '/api/v1/party/tp/emoji/getList'
  /// - 参数【queryParameters-路径参数类型】：
  ///     uid: 自己的用户id，类型String
  /// - 请求方式：GET
  /// - 返回值：Map<String, dynamic>
  /// {
//   "emojiList": [
//     {
//       "name": "emoji_name_1",
//       "url": "emoji_url_1",
//       "vip": 0,
//       "tagId": 1,
//       "status": 1,
//       "sort": 1,
//       "img": "emoji_image_url_1",
//       "type": "1",
//       "errorMessage": null
//     },
//     {
//       "name": "emoji_name_2",
//       "url": "emoji_url_2",
//       "vip": 1,
//       "tagId": 2,
//       "status": 1,
//       "sort": 2,
//       "img": "emoji_image_url_2",
//       "type": "1",
//       "errorMessage": "VIP only"
//     }
//   ],
//   "emojiTabs": [
//     {
//       "id": 1,
//       "name": "tab_name_1",
//       "url": "tab_url_1",
//       "sort": 1,
//       "content": null,
//       "emojiList": null
//     },
//     {
//       "id": 2,
//       "name": "tab_name_2",
//       "url": "tab_url_2",
//       "sort": 2,
//       "content": "Some content",
//       "emojiList": [
//         {
//           "name": "tab_emoji_name",
//           "url": "tab_emoji_url",
//           "vip": 0,
//           "tagId": 3,
//           "status": 1,
//           "sort": 1,
//           "img": "tab_emoji_img",
//           "type": "1",
//           "errorMessage": null
//         }
//       ]
//     }
//   ]
// }
  /// - 调用时机：
  ///     1. 在房间里面，上麦的人需要获取表情包列表来发送表情包。
  void getEmjo({NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// log
  /// URL:'/api/v1/party/popup/saveLog'; //log
  /// - 参数【data-表单参数类型】：
  ///     List<Map<String, dynamic>> params
  ///     params = [
  ///       {
  ///         "event": "event",
  ///         "time": "time",
  ///         "uid": "uid"
  ///         "extra": "extra"
  ///       }
  ///     ]
  ///     event: 事件，类型String
  ///     time: 时间，类型String
  ///     uid: 用户ID，类型String
  ///     extra: 额外信息，类型String
  ///     比如：
  ///  Map<String, dynamic> map = {
  //   "event": event,
  //   "time": "${DateTime.now().millisecondsSinceEpoch}",
  //   "uid": Get.find<RootLogic>().userInfo.value?.uid ?? ""
  // };
  // if (extra != null) {
  //   map["extra"] = extra;
  // }
  /// - 请求方式：POST
  /// - 返回值：bool【是否保存日志成功】
  /// - 调用时机：
  ///     1. 记录日志【当报错时】
  void log(List<dynamic> maps,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///启动banner
  /// URL: '/api/v1/party/popup/getBannerByType'; //获取banner
  /// - 参数【queryParameters-路径参数类型】：
  ///     type: 类型，类型String【2开屏 3房间 1首页】
  /// - 请求方式：GET
  /// - 返回值：List<TabRoomBannerListEntity>【启动banner列表】
  /// [
//   {
//     "id": 1,
//     "type": 1,
//     "position": 1,
//     "startTm": 1672531200,
//     "endTm": 1675209600,
//     "bodyMap": {
//       "banner": "https://example.com/top-banner.jpg",
//       "h5url": "https://example.com/top-promo",
//       "title": "Top Banner",
//       "skip_url": "https://example.com/top-redirect",
//       "skip_type": "native"
//     }
//   },
//   {
//     "id": 2,
//     "type": 2,
//     "position": 3,
//     "startTm": 1672531200,
//     "endTm": 1675209600,
//     "bodyMap": {
//       "banner": "https://example.com/footer-banner.jpg",
//       "h5url": "https://example.com/footer-promo",
//       "title": "Footer Banner",
//       "skip_url": "https://example.com/footer-redirect",
//       "skip_type": "webview"
//     }
//   }
// ]
  /// - 调用时机：
  ///     1. 启动app时需要获取启动Splash开屏图。
  ///     2. 进入房间时需要获取房间banner列表。
  ///     3. 进入首页时需要获取首页banner列表。
  void getCommonBanners(String type,
      {NetSuccessCallback<List<TabRoomBannerListEntity>>? onSuccess,
      NetErrorCallback? onError});

  ///常用公开配置
  /// URL: '/api/v1/party/version/getPublicConfig'; //config
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GET
  /// - 返回值：DanaConfigModel?【常用配置】
  ///{
//   "wealthLevelPublicChatLimit": 10,
//   "charmLevelPublicChatLimit": 5,
//   "wealthLevelMessageLimit": 20,
//   "charmLevelMessageLimit": 15,
//   "vipLevelPublicChatLimit": 30,
//   "vipLevelMessageLimit": 25,
//   "publicChatLuckyMessageTimes": 3,
//   "sendPublicChatPictureVipLevel": 2,
//   "sendPublicChatPictureUrl": "https://example.com/chat-picture.png",
//   "snapchatLogin": 1,
//   "googleLoginType": 2
// }
  /// - 调用时机：
  ///     1. 启动app时需要获取常用配置，来判断是否开启了认证登录方式以及vip属性，一些入口配置。
  ///     2. 获取vip发言限制等配置。
  void getDanaConfig(
      {NetSuccessCallback<DanaConfigModel?>? onSuccess,
      NetErrorCallback? onError});

  ///打开app
  /// URL: '/api/v1/account/session/openApp'; //attrConfig
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：POST
  /// - 返回值：bool【是否上报成功】
  /// - 调用时机：
  ///     1. 启动app时在轮播图上报用户打开了app。
  void openApp({NetSuccessCallback? onSuccess, NetErrorCallback? onError});
}
