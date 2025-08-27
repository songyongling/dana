/// @class : RequestApi
/// @name : Kimi
/// @description :请求接口管理
class RequestApi {
  //******************************登录相关type*********************************//

  //////////////手机号/////////////////////////
  ///发送验证码
  static const String sentCodeByPhone =
      '/api/v1/account/session/sms/captcha/send';

  ///密码登录
  static const String loginByPassword =
      '/api/v1/account/session/pwd/captcha/login';

  ///验证码校验
  static const String smsLogin = '/api/v1/account/session/sms/captcha/login';

  ///密码设置
  static const String pwdUpdateLogin =
      '/api/v1/account/session/pwd/update/login';

  ///忘记密码
  static const String pwdUpdate = '/api/v1/account/session/pwd/update';

  ///邮箱
  static const String sentCodeByMailbox =
      '/api/v1/account/session/captcha/emailapp/send';
  static const String loginByMailbox =
      '/api/v1/account/session/captcha/emailapp/login';

  //////////////google//////////////
  static const String loginByGoogleState =
      '/api/v1/account/session/oauth/googleapp/request';
  static const String loginByGoogle =
      '/api/v1/account/session/oauth/googleapp/login';

  /// 谷歌登录oauth2认证方式，不需要request。
  static const String loginByGoogleWeb =
      '/api/v1/account/session/oauth/googleweb/login';

  //////////////apple//////////////
  static const String loginByAppleState =
      '/api/v1/account/session/oauth/appleapp/request';
  static const String appleLogin =
      '/api/v1/account/session/oauth/appleapp/login';

  //////////////google//////////////
  static const String loginBySnapState =
      '/api/v1/account/session/oauth/snapchat/request';
  static const String snapLogin =
      '/api/v1/account/session/oauth/snapchat/login';

  static const String logout = '/api/v1/account/session/logout'; //退出登录
  static const String loginRevokeCancel =
      '/api/v1/account/user/revokeCancel'; //撤销注销

  //******************************Common相关type*********************************//
  static const String uploadPic = '/api/v1/party/oss/upload'; //上传文件接口

  //***************************************************************//
  static const String getNewUser = '/api/v1/account/user/getNewUser'; //是否新用户
  static const String isNewUser = '/api/v1/account/user/isNewUser'; //是否新用户
  static const String setUserInfo = '/api/v1/account/user/setUserInfo'; //设置用户信息
  static const String getUserInfo = '/api/v1/account/user/getUserInfo'; //获取用户信息
  static const String updateUserInfo =
      '/api/v1/account/user/updateUserInfo'; //更新用户数据
  static const String mineInfoCount =
      '/api/v1/account/concern/getCount'; // 关注/好友/粉丝数量
  static const String roomHomePageRec =
      '/api/v1/account/user/homePageRec'; // 房间引导推荐
  static const String roomGetUserInfo =
      "/api/v1/account/user/getRoomUser"; //房间资料卡查询
  static const String getCountry = "/api/v1/guild/zone/cfg/getAll"; //获取国家
  ///just_friend_chat
  // forbid follow
  static const String extUpdateUser = "/api/v1/account/ext/updateUserExt";

  ///更新用户额外信息
  static const String extGetAll = "/api/v1/account/ext/getAll";

  ///获取用户额外信息
  static const String checkForbidFollow =
      "/api/v1/account/ext/checkForbidFollow";

  ///检测能够耿穗
  ////////他人主页///////////////////
  static const String getRoomUserDetail =
      '/api/v1/account/user/getRoomUserDetail'; //资料详情页
  static const String visitorAdd = '/api/v1/account/concern/visitor'; //游客进入他人主页
  static const String userInfoCount =
      '/api/v1/account/concern/getUserProfileCount'; //资料页数量
  static const String userInfoAgencyInfo =
      '/api/v1/guild/info/getGuildInfoByUserId'; //公会信息
  static const String userInfoVehicle =
      '/api/v1/props/dress/findUserVehicle'; //座驾
  static const String userInfoHeadwear =
      '/api/v1/props/dress/findUserHeadwear'; //头饰
  static const String userInfoGift =
      '/api/v1/props/giftWall/getGiftWallByUserId'; //礼物
  static const String checkInRoom = '/api/v1/room/action/checkInRoom'; //是否在房间

  static const String contractMineList =
      "/api/v1/account/relationship/getMyRelationshipLists"; //获取我的契约关系列表
  static const String giftWall = '/api/v1/account/user/giftWall'; //礼物墙
  static const String giftWallList =
      '/api/v1/account/user/profileGiftWall'; // 礼物图鉴
  static const String mineNobleDetail = '/api/v1/noble/getLists'; // 贵族等级
  static const String mineNobleConfig = '/api/v1/noble/config'; // 贵族等级配置
  static const String mineBuyNoble = '/api/v1/noble/buyNobleLevel'; // 购买贵族等级
  ////////用户照片墙///////////////////
  static const String mineAlbumList = '/api/v1/account/user/getImgs'; //我的照片墙
  static const String mineAlbumAdd = '/api/v1/account/user/addImgs'; //照片墙新增
  static const String mineAlbumDelete = '/api/v1/account/user/delImgs'; //照片墙删除
  static const String mineAlbumUpdate =
      '/api/v1/account/user/updateImgs'; //照片墙修改排序
  ////////用户标签///////////////////
  static const String mineTagList = '/api/v1/account/user/getTags'; //标签列表所有
  static const String mineUserTagList =
      '/api/v1/account/user/getUserTags'; //当前用户标签列表
  static const String mineUpdateTag =
      '/api/v1/account/user/updateUserTag'; //编辑用户标签
  ////////用户关系///////////////////
  static const String contractSettingList =
      "/api/v1/account/user/getRelationshipConfig"; //获取用户契约关系配置
  static const String contractSetting =
      "/api/v1/account/user/setRelationshipConfig"; //设置用户契约关系开关
  static const String relationList =
      '/api/v1/account/user/relationshipRank'; // 关系榜
  ///////////////////////////
  static const String mineRelationList =
      '/api/v1/account/concern/getList'; //获取关系列表
  static const String followUid = '/api/v1/account/concern/update'; //关注（取消关注）
  static const String deleteUser = '/api/v1/account/inner/user/delete'; //删除账号

  //***************************************************************//
  static const String giftUpdateV2 =
      '/api/v1/props/giftConfig/update/v2'; //获取礼物配置
  static const String dressV2 =
      '/api/v1/props/dress/getDressConfigLists/v2'; //获取装饰配置【头像框列表】
  /////////装扮中心(我的背包)/////////
  static const String decorationList = '/api/v1/props/dress/get'; //装扮列表
  static const String mineBackPack = '/api/v1/props/dress/myDress'; // 我的背包
  static const String mineLevelDetail =
      '/api/v1/props/dress/getDressConfigLists'; // 财富等级
  static const String decorationGet = '/api/v1/props/dress/convert'; //装扮兑换
  static const String mineBackPackUpdate =
      '/api/v1/props/dress/update'; // 选中/卸下 装扮

  /////////我的钱包/////////
  static const String getGoldInfo =
      '/api/v1/props/userWall/getGoldInfo'; //当前用户获取金币数和钻石数
  static const String getDiamondList =
      '/api/v1/payment/products/google/list'; //内购商品配置接口
  static const String orderCreate =
      '/api/v1/payment/order/google/create'; //订单创建
  static const String orderVerify =
      '/api/v1/payment/order/google/verify'; //订单验证
  static const String orderVerifyV2 =
      '/api/v1/payment/order/google_v2/verify'; //订单验证
  static const String getAppleDiamondList =
      '/api/v1/payment/products/apple/list'; //内购商品配置接口
  static const String appleOrderCreate =
      '/api/v1/payment/order/apple/create'; //订单创建【给iOS用的】
  static const String appleOrderVerify =
      '/api/v1/payment/order/apple/verify'; //订单验证【给iOS用的】
  static const String appleOrderVerifyV2 =
      '/api/v1/payment/order/apple_v2/verify'; //订单验证【给ios用的】

  static const String diamondExchange =
      '/api/v1/props/userWall/setCoinExchangeDiamond'; //钻石兑换金币接口
  static const String getMyGoldList =
      '/api/v1/props/userWall/getMyGoldList'; //金币/钻石充值明细接口
  static const String helipay = '/api/v1/payment/payout/apply/helipay'; //充值

  static const String propsetGiveGiftV2 = '/api/v1/props/gift/multiSend'; //多人送礼
  static const String getGiftWallByUser =
      '/api/v1/props/giftWall/v2/getGiftWallByUser'; //剩余库存
  static const String messageSetRedEnvelope =
      '/api/v1/props/diamond/sendRedEnvelopeSingle'; //发红包
  static const String messageGetRedEnvelopeReceive =
      '/api/v1/props/diamond/receiveRedEnvelopeSingle'; //领红包
  //******************************Mine相关type*********************************//

  static const String getReportList =
      '/api/v1/complaint/getReasonList'; //获取举报列表
  static const String reportAdd = '/api/v1/party/popup/inform'; //举报
  static const String blackUpdate = '/api/v1/account/black/update'; //黑名单添加/移除
  static const String appUpdate = '/api/v1/party/version/detect'; //版本更新
  static const String giftExhibitionList = '/api/v1/giftHail/list'; // 礼物展馆列表
  static const String getGiftExhibitionAward =
      '/api/v1/giftHail/getSettleAWard'; // 礼物展馆获取奖励

  //******************************动态相关type*********************************//
  static const String momentsList = '/api/v1/dynamic/list'; //动态列表
  static const String momentsThumb = '/api/v1/dynamic/like'; //动态点赞
  static const String momentsThumbCancel = '/api/v1/dynamic/unlike'; //动态点赞取消

  //******************************消息相关type*********************************//
  static const String messageGetToken =
      '/api/v1/momentsmessage/imaction/initsig'; //获取imtoken
  static const String messageInit = '/api/v1/account/im/init'; //获取im用户信息
  static const String messageEnablePublicChat =
      '/api/v1/account/im/enablePublicChat';

  ///公屏是否可用
  static const String messageEnableMessageChat =
      '/api/v1/account/im/enableMessageChat';

  ///私聊是否可用

  // 旧接口
  static const String sayHi = '/api/v1/sayHi/list'; //新用户打招呼列表
  static const String interactList = '/api/v1/interact/getList'; //互动消息列表
  static const String getLatestInteract =
      '/api/v1/interact/findLast'; //获取最新互动消息
  static const String messageImQuickSayInit =
      '/api/v1/imQuickSay/init'; //获取快捷消息列表
  static const String messageImQuickSaySayDel =
      '/api/v1/imQuickSay/sayDel'; //获取快捷消息删除
  static const String messageImQuickSaySaySave =
      '/api/v1/imQuickSay/saySave'; //获取快捷消息保存
  static const String getRelationshipApplyInfo =
      '/api/v1/user/getRelationshipApplyInfo'; //获取cp邀请详情

  //******************************房间相关type*********************************//
  static const String getRankTop3 = '/api/v1/props/rank/getRankTop3'; //获取首页标签列表
  static const String getWealthRankByDay =
      '/api/v1/props/rank/getWealthRankByDay'; //获取财富日榜
  static const String getWealthRankByWeek =
      '/api/v1/props/rank/getWealthRankByWeek'; //获取财富周榜
  static const String getWealthRankByMonth =
      '/api/v1/props/rank/getWealthRankByMonth'; //获取财富月榜
  static const String getCharmRankByDay =
      '/api/v1/props/rank/getCharmRankByDay'; //获取魅力日榜
  static const String getCharmRankByWeek =
      '/api/v1/props/rank/getCharmRankByWeek'; //获取魅力周榜
  static const String getCharmRankByMonth =
      '/api/v1/props/rank/getCharmRankByMonth'; //获取魅力月榜
  static const String getRoomRankByDay =
      '/api/v1/props/rank/getRoomRankByDay'; //获取房间日榜
  static const String getRoomRankByWeek =
      '/api/v1/props/rank/getRoomRankByWeek'; //获取房间周榜
  static const String getRoomRankByMonth =
      '/api/v1/props/rank/getRoomRankByMonth'; //获取房间月榜
  static const String homeRoomList = '/api/v1/room/app/roomList'; //获取首页房间列表
  static const String roomLiveStatus = "/api/v1/room/action/isLive"; //获取开播状态
  static const String roomsGetTagList =
      "/api/v1/room/action/labelList"; //开播标签列表
  static const String roomGetProperty =
      "/api/v1/room/action/getRoomProperty"; //获取房间属性
  static const String roomsCreateLive = "/api/v1/room/action/createLive"; //房间开播
  static const String inRoom = '/api/v1/room/action/inRoom'; //进入房间
  static const String leaveRoom = '/api/v1/room/action/leaveRoom'; //离开房间
  static const String roomWheatBlockade =
      "/api/v1/room/action/wheatBlockade"; //麦位封锁列表
  static const String getPopupList = '/api/v1/party/popup/getList'; //房间banner
  static const String roomCloseLive = "/api/v1/room/action/closeLive"; //关播
  static const String roomWheatBlockadeSave =
      "/api/v1/room/action/wheatBlockadeSave"; //麦位封锁操作
  static const String roomBlacklist =
      "/api/v1/room/action/lockInRoomList"; //房间黑名单列表
  static const String roomRemoveBlack =
      "/api/v1/room/action/unlockInRoom"; //房间黑名单列表
  static const String roomGetForbidChatUserList =
      "/api/v1/room/action/getForbidChatUserList"; //房间禁言列表
  static const String roomSetRoomProperty =
      "/api/v1/room/action/setRoomProperty"; //设置房间属性
  static const String roomModifyTitle =
      '/api/v1/room/action/modifyTitle'; // 房间标题修改
  static const String roomGetBackgroundList =
      "/api/v1/room/action/getBackgroundSettings"; //获取房间背景列表
  static const String roomSetBackground =
      "/api/v1/room/action/setBackground"; //房间背景设置
  static const String getChannelKey =
      '/api/v1/momentsmessage/zego/getToken'; //获取极构token
  static const String roomOnlineUserByRank =
      "/api/v1/room/action/topUser"; //房间在线观众列表-榜单
  static const String roomOnlineUserByTime =
      "/api/v1/room/action/onlineUser"; //房间在线观众列表-时间
  static const String onlineTop5User =
      "/api/v1/room/action/onlineTop5User"; //房间在线观众列表-前五

  static const String roomSendSocketMsg =
      "/api/v1/room/action/sendmsg"; //发送socket
  static const String heartbeat = '/api/v1/room/action/heartbeat'; //房间心跳
  static const String roomAdminList = "/api/v1/room/action/adminList"; //房间管理员列表
  static const String roomManagerAdd = "/api/v1/room/action/adminAdd"; //房间管理添加
  static const String roomManagerDel = "/api/v1/room/action/adminDel"; //房间管理删除
  static const String roomSuperAdminInvite =
      "/api/v1/room/action/superAdminInvite"; //邀请superAdmin
  static const String roomSuperAdminList =
      "/api/v1/room/action/superAdminList"; //super房间管理员列表
  static const String roomSuperAdminDel = "/api/v1/room/action/superAdminDel";

  ///删除
  static const String roomSuperAdminSort = "/api/v1/room/action/adminSort";

  ///排序

  static const String roomMicList = "/api/v1/room/action/micList"; //房间麦位列表

  static const String log = '/api/v1/party/popup/saveLog'; //log

  static const String roomDelForbidUser =
      "/api/v1/room/action/delForbidUser"; //房间移除禁言用户
  static const String roomWheatLabel =
      "/api/v1/room/action/wheatLabel"; //获取麦位标签
  static const String roomWheatLabelSave =
      "/api/v1/room/action/wheatLabelSave"; //编辑麦位标签
  static const String roomsSetPoster = "/api/v1/room/action/setPoster"; //房间设置海报
  static const String checkRoomPwd =
      "/api/v1/room/action/checkRoomPwd"; //校验厅psd
  static const String userSearch = '/api/v1/account/user/search'; //房间用户搜索
  static const String userFansSearch =
      '/api/v1/account/user/searchForFans'; //房间用户搜索
  static const String userFansShare =
      '/api/v1/momentsmessage/interact/roomShareImLimit'; //房间用户分享
  static const String voiceList = '/api/v1/room/admin/syncRoomUser'; //voiceList

  // ------旧接口
  static const String homeBanners =
      '/api/v1/party/popup/getBanner'; //获取首页banner

  static const String roomGetGlobalMsgList =
      "/api/v1/room/getGlobalMsgList"; //世界消息列表
  static const String roomRankAll = "/api/v1/rank/rankList"; //全站榜单
  static const String roomRankKeep = "/api/v1/rank/guardList"; //守护榜单
  static const String roomGetChatSysMsg =
      "/api/v1/msg/getChatSysMsg"; //获取全站公屏消息
  static const String roomDayRank =
      '/api/v1/props/rank/getRoomWealthOfDay'; // 房间日榜值

  //****************************** 契约相关type*********************************//
  static const String contractBind = "/api/v1/user/bindRelationship"; //绑定契约关系
  static const String contractBindRemove =
      "/api/v1/user/unBindRelationship"; //解除契约关系
  static const String contractBindRemoveCheck =
      "/api/v1/user/checkUnlockRelationship"; //检查解锁契约关系
  static const String contractBindRefuse =
      "/api/v1/user/rejectBindRelationship"; //拒绝绑定契约关系

  static const String contractUnlock =
      "/api/v1/user/unlockRelationshipSeat"; //获取我的契约关系列表

//****************************** 游戏type*********************************//
  static const String verifyGetGameList =
      "/api/v1/party/tp/verify/getGameList"; //游戏列表
  static const String verifyGetToken =
      "/api/v1/party/tp/verify/getToken"; //游戏token
  static const String emjo = "/api/v1/party/tp/emoji/getList"; //emjo

  static const String commonBanners =
      '/api/v1/party/popup/getBannerByType'; //获取banner
  static const String commonConfig =
      '/api/v1/party/version/getPublicConfig'; //config
  static const String openApp = '/api/v1/account/session/openApp'; //attrConfig

//****************************** 爆弹*********************************//
  static const String boxGetReward =
      "/api/v1/activity/box/getReward"; //getReward【boxGetLastOpen获取列表之后会去检测】
  static const String boxGetNow = "/api/v1/activity/box/getNow"; //getNow
  static const String boxGetDetail =
      "/api/v1/activity/box/getDetail"; //getDetail
  static const String boxGetLastOpen =
      "/api/v1/activity/box/getLastOpen"; //getLastOpen【房间页面初始化时会调用】
  static const String boxGetConfig =
      "/api/v1/activity/box/getConfig"; //boxGetConfig

//****************************** 勋章*********************************//
  static const String medalGetWear = "/api/v1/account/medal/getWearGroup";
  static const String medalGetByUserId = "/api/v1/account/medal/getByUserId";
  static const String medalGetAll = "/api/v1/account/medal/getAll";
  static const String medalWear = "/api/v1/account/medal/wearGroup";
  static const String medalGetList = "/api/v1/account/medal/getPageList";
  static const String medalGetTabList = "/api/v1/account/medal/getTabList";

  static const String medalTitleGetWear = "/api/v1/account/title/getWearGroup";
  static const String medalTitleGetByUserId =
      "/api/v1/account/title/getByUserId";
  static const String medalTitleGetAll = "/api/v1/account/title/getAll";
  static const String medalTitleWear = "/api/v1/account/title/wearGroup";
  static const String medalTitleGetList = "/api/v1/account/title/getPageList";

//****************************** cp*********************************//
  static const String cpPage = "/api/v1/activity/cp/page"; //cpPage
  static const String cpCancel = "/api/v1/activity/cp/cancel"; //cpCancel
}
