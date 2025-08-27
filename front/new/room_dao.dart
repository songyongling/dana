import 'package:encounter/model/room/game/game_list_model.dart';
import 'package:encounter/model/room/room_my_seat_tag_entity.dart';
import 'package:encounter/model/room/room_seat_manager_entity.dart';
import 'package:encounter/model/room/tab_room_guide_entity.dart';

import '../http/http_utils.dart';
import '../model/room/rank_top3_entity.dart';

abstract class RoomDao {
  /// 获取即构token
  ///  URL: '/api/v1/momentsmessage/zego/getToken'; //获取极构token
  /// - 参数【queryParameters-路径参数类型】：
  ///     rid: 房间ID，类型String
  /// - 请求方式：GET
  /// - 返回值：RoomAgoraTokenEntity【即构token】
  /// {
//   "uid": "12345",
//   "channel": "room_67890",
//   "token": "006abc123def456ghi789jkl012mno345pqr678stu901vwx234yz",
//   "expire": "3600"
// }
  /// - 调用时机：
  ///     1. 在房间页面获取即构token去加入音视频房间。【token过期后，需要重新获取】
  void getZegoToken(String rid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 首页banner
  /// URL: '/api/v1/party/popup/getBanner'; //获取首页banner
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GET
  /// - 返回值：List<TabRoomBannerListEntity>【banner列表】
  /// [
//   {
//     "id": 1,
//     "type": 1,
//     "position": 1,
//     "startTm": 1672531200,
//     "endTm": 1675209600,
//     "bodyMap": {
//       "banner": "https://example.com/top_banner.jpg",
//       "title": "Top Offer"
//     }
//   },
//   {
//     "id": 2,
//     "type": 2,
//     "position": 3,
//     "bodyMap": {
//       "banner": "https://example.com/footer_banner.jpg",
//       "h5url": "https://example.com/terms",
//       "skip_type": "browser"
//     }
//   }
// ]
  /// - 调用时机：
  ///     1. 在首页获取banner列表。
  void getHomeBanners(
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 排行榜前三
  /// URL: '/api/v1/props/rank/getRankTop3'; //获取排行榜前三
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GET
  /// - 返回值：{
  /// "room": List<UserInfoOfRank>【房间榜前三】,
  /// "charm": List<UserInfoOfRank>【魅力榜前三】,
  /// "wealth": List<UserInfoOfRank>【财富榜前三】
  /// }
  /// - 调用时机：
  ///     1. 在首页获取排行榜前三。
  void getRankTop3(
      {NetSuccessCallback<dynamic>? onSuccess, NetErrorCallback? onError});

  /// 财富日榜
  /// URL: '/api/v1/props/rank/getWealthRankByDay'; //获取财富日榜
  /// - 参数【queryParameters-路径参数类型】：
  ///     rid: String? 【房间ID】【不传则获取全站】
  ///     limit: int 【限制条数】
  /// - 请求方式：GET
  /// - 返回值：List<UserInfoOfRank>【财富日榜列表】
  /// [{
//   "userId": "123456789",
//   "danaId": "dana_987654321",
//   "nickName": "SuperUser",
//   "avatar": "https://example.com/avatars/123456789.jpg",
//   "sex": 1,
//   "country": "US",
//   "rankVal": 15000,
//   "rankIndex": 3,
//   "wealthLv": 15,
//   "charmLv": 12,
//   "nobleLevel": 5
// }]
  /// - 调用时机：
  ///     1. 在房间页面获取财富日榜。
  ///     2. 在首页点排行榜图标进入排行榜页面获取财富总榜日榜。
  void getWealthRankByDay(String? rid,
      {NetSuccessCallback<List<UserInfoOfRank>>? onSuccess,
      NetErrorCallback? onError});

  /// 财富周榜
  /// URL: '/api/v1/props/rank/getWealthRankByWeek'; //获取财富周榜
  /// - 参数【queryParameters-路径参数类型】：
  ///     rid: String? 【房间ID】【不传则获取全站】
  ///     limit: int 【限制条数】
  /// - 请求方式：GET
  /// - 返回值：List<UserInfoOfRank>【财富周榜列表】
  /// [{
//   "userId": "123456789",
//   "danaId": "dana_987654321",
//   "nickName": "SuperUser",
//   "avatar": "https://example.com/avatars/123456789.jpg",
//   "sex": 1,
//   "country": "US",
//   "rankVal": 15000,
//   "rankIndex": 3,
//   "wealthLv": 15,
//   "charmLv": 12,
//   "nobleLevel": 5
// }]
  /// - 调用时机：
  ///     1. 在房间页面获取财富周榜。
  ///     2. 在首页点排行榜图标进入排行榜页面获取财富总榜周榜。
  void getWealthRankByWeek(String? rid,
      {NetSuccessCallback<dynamic>? onSuccess, NetErrorCallback? onError});

  /// 财富月榜
  /// URL: '/api/v1/props/rank/getWealthRankByMonth'; //获取财富月榜
  /// - 参数【queryParameters-路径参数类型】：
  ///     rid: String? 【房间ID】【不传则获取全站】
  ///     limit: int 【限制条数】
  /// - 请求方式：GET
  /// - 返回值：List<UserInfoOfRank>【财富月榜列表】
  /// [{
//   "userId": "123456789",
//   "danaId": "dana_987654321",
//   "nickName": "SuperUser",
//   "avatar": "https://example.com/avatars/123456789.jpg",
//   "sex": 1,
//   "country": "US",
//   "rankVal": 15000,
//   "rankIndex": 3,
//   "wealthLv": 15,
//   "charmLv": 12,
//   "nobleLevel": 5
// }]
  /// - 调用时机：
  ///     1. 在房间页面获取财富月榜。
  ///     2. 在首页点排行榜图标进入排行榜页面获取财富总榜月榜。
  void getWealthRankByMonth(String? rid,
      {NetSuccessCallback<dynamic>? onSuccess, NetErrorCallback? onError});

  /// 魅力日榜
  /// URL: '/api/v1/props/rank/getCharmRankByDay'; //获取魅力日榜
  /// - 参数【queryParameters-路径参数类型】：
  ///     rid: String? 【房间ID】【不传则获取全站】
  ///     limit: int 【限制条数】
  /// - 请求方式：GET
  /// - 返回值：List<UserInfoOfRank>【魅力日榜列表】
  /// [{
//   "userId": "123456789",
//   "danaId": "dana_987654321",
//   "nickName": "SuperUser",
//   "avatar": "https://example.com/avatars/123456789.jpg",
//   "sex": 1,
//   "country": "US",
//   "rankVal": 15000,
//   "rankIndex": 3,
//   "wealthLv": 15,
//   "charmLv": 12,
//   "nobleLevel": 5
// }]
  /// - 调用时机：
  ///     1. 在房间页面获取魅力日榜。
  ///     2. 在首页点排行榜图标进入排行榜页面获取魅力总榜日榜。
  void getCharmRankByDay(String? rid,
      {NetSuccessCallback<dynamic>? onSuccess, NetErrorCallback? onError});

  /// 魅力周榜
  /// URL: '/api/v1/props/rank/getCharmRankByWeek'; //获取魅力周榜
  /// - 参数【queryParameters-路径参数类型】：
  ///     rid: String? 【房间ID】
  ///     limit: int 【限制条数】
  /// - 请求方式：GET
  /// - 返回值：List<UserInfoOfRank>【魅力周榜列表】
  /// [{
//   "userId": "123456789",
//   "danaId": "dana_987654321",
//   "nickName": "SuperUser",
//   "avatar": "https://example.com/avatars/123456789.jpg",
//   "sex": 1,
//   "country": "US",
//   "rankVal": 15000,
//   "rankIndex": 3,
//   "wealthLv": 15,
//   "charmLv": 12,
//   "nobleLevel": 5
// }]
  /// - 调用时机：
  ///     1. 在房间页面获取魅力周榜。
  ///     2. 在首页点排行榜图标进入排行榜页面获取魅力总榜周榜。
  void getCharmRankByWeek(String? rid,
      {NetSuccessCallback<dynamic>? onSuccess, NetErrorCallback? onError});

  /// 魅力月榜
  /// URL: '/api/v1/props/rank/getCharmRankByMonth'; //获取魅力月榜
  /// - 参数【queryParameters-路径参数类型】：
  ///     rid: String? 【房间ID】【不传则获取全站】
  ///     limit: int 【限制条数】
  /// - 请求方式：GET
  /// - 返回值：List<UserInfoOfRank>【魅力月榜列表】
  /// [{
//   "userId": "123456789",
//   "danaId": "dana_987654321",
//   "nickName": "SuperUser",
//   "avatar": "https://example.com/avatars/123456789.jpg",
//   "sex": 1,
//   "country": "US",
//   "rankVal": 15000,
//   "rankIndex": 3,
//   "wealthLv": 15,
//   "charmLv": 12,
//   "nobleLevel": 5
// }]
  /// - 调用时机：
  ///     1. 在房间页面获取魅力月榜。
  ///     2. 在首页点排行榜图标进入排行榜页面获取魅力总榜月榜。
  void getCharmRankByMonth(String? rid,
      {NetSuccessCallback<dynamic>? onSuccess, NetErrorCallback? onError});

  /// 房间日榜
  /// URL: '/api/v1/props/rank/getRoomRankByDay'; //获取房间日榜
  /// - 参数【queryParameters-路径参数类型】：
  ///     rid: String? 【房间ID】【不传则获取全站】
  ///     limit: int 【限制条数】
  /// - 请求方式：GET
  /// - 返回值：List<UserInfoOfRank>【房间日榜列表】
  /// [{
//   "userId": "123456789",
//   "danaId": "dana_987654321",
//   "nickName": "SuperUser",
//   "avatar": "https://example.com/avatars/123456789.jpg",
//   "sex": 1,
//   "country": "US",
//   "rankVal": 15000,
//   "rankIndex": 3,
//   "wealthLv": 15,
//   "charmLv": 12,
//   "nobleLevel": 5
// }]
  /// - 调用时机：
  ///     1. 在房间页面获取房间日榜。
  ///     2. 在首页点排行榜图标进入排行榜页面获取房间总榜日榜。
  void getRoomRankByDay(String? rid,
      {NetSuccessCallback<dynamic>? onSuccess, NetErrorCallback? onError});

  /// 房间周榜
  /// URL: '/api/v1/props/rank/getRoomRankByWeek'; //获取房间周榜
  /// - 参数【queryParameters-路径参数类型】：
  ///     rid: String? 【房间ID】【不传则获取全站】
  ///     limit: int 【限制条数】
  /// - 请求方式：GET
  /// - 返回值：List<UserInfoOfRank>【房间周榜列表】
  /// [{
//   "userId": "123456789",
//   "danaId": "dana_987654321",
//   "nickName": "SuperUser",
//   "avatar": "https://example.com/avatars/123456789.jpg",
//   "sex": 1,
//   "country": "US",
//   "rankVal": 15000,
//   "rankIndex": 3,
//   "wealthLv": 15,
//   "charmLv": 12,
//   "nobleLevel": 5
// }]
  /// - 调用时机：
  ///     1. 在房间页面获取房间周榜。
  ///     2. 在首页点排行榜图标进入排行榜页面获取房间总榜周榜。
  void getRoomRankByWeek(String? rid,
      {NetSuccessCallback<dynamic>? onSuccess, NetErrorCallback? onError});

  /// 房间月榜
  /// URL: '/api/v1/props/rank/getRoomRankByMonth'; //获取房间月榜
  /// - 参数【queryParameters-路径参数类型】：
  ///     rid: String? 【房间ID】
  ///     limit: int 【限制条数】
  /// - 请求方式：GET
  /// - 返回值：List<UserInfoOfRank>【房间月榜列表】
  /// [{
//   "userId": "123456789",
//   "danaId": "dana_987654321",
//   "nickName": "SuperUser",
//   "avatar": "https://example.com/avatars/123456789.jpg",
//   "sex": 1,
//   "country": "US",
//   "rankVal": 15000,
//   "rankIndex": 3,
//   "wealthLv": 15,
//   "charmLv": 12,
//   "nobleLevel": 5
// }]
  /// - 调用时机：
  ///     1. 在房间页面获取房间月榜。
  ///     2. 在首页点排行榜图标进入排行榜页面获取房间总榜月榜。
  void getRoomRankByMonth(String? rid,
      {NetSuccessCallback<dynamic>? onSuccess, NetErrorCallback? onError});

  /// 首页房间列表
  /// URL: '/api/v1/room/action/roomList'; //获取首页房间列表
  /// - 参数【queryParameters-路径参数类型】：
  ///     page: int 【页码】
  ///     act: String 【活动ID】
  ///     labelId: String 【标签ID】
  /// - 请求方式：GET
  /// - 返回值：TabRoomListEntity【首页房间列表】
  /// {
//   "roomList": [
//     {
//       "rid": "room123",
//       "danaId": "dana456",
//       "uid": "user789",
//       "avatar": "https://example.com/avatars/user789.jpg",
//       "title": "Music Live Room",
//       "desc": "Come enjoy great music!",
//       "heatNum": "15000",
//       "labelId": "label1",
//       "labelName": "Music",
//       "poster": "https://example.com/posters/room123.jpg",
//       "country": "US",
//       "labelColor": "#FF5733",
//       "red_envelope": "active",
//       "labelNameIcon": "https://example.com/icons/music.png",
//       "voiceList": [
//         {
//           "voiceId": "voice1",
//           "voiceUrl": "https://example.com/voices/sample.mp3"
//         }
//       ],
//       "beauty_uid": "beauty123",
//       "boxUrl": "https://example.com/boxes/giftbox.png",
//       "boxLv": 3,
//       "boxExpPercent": 0.75
//     }
//   ],
//   "total": "100",
//   "totalPage": "10"
// }
  /// - 调用时机：
  ///     1. 在首页获取房间列表。
  void getHomeRoomList(int page, String act, String labelId,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间用户搜索
  /// URL: '/api/v1/account/user/search'; //房间用户搜索
  /// - 参数【queryParameters-路径参数类型】：
  ///     keyword: String 【搜索关键词】
  ///     type: String 【搜索类型, "room"房间, "user"用户】
  ///     page: int 【页码】
  ///     pageSize: int 【每页条数, 默认10】
  /// - 请求方式：GET
  /// - 返回值：UserSearchEntity【房间用户搜索结果】
  /// {
//   "roomList": [
//     {
//       "id": 123,
//       "userId": "user123",
//       "danaId": "dana123",
//       "username": "john_doe",
//       "nickname": "John",
//       "email": "john@example.com",
//       "avatar": "https://example.com/avatar.jpg",
//       "sex": 1,
//       "birthday": "1990-01-01",
//       "status": 1,
//       "origin": "US",
//       "desc": "Some description",
//       "createdAt": 1625097600,
//       "updatedAt": 1625097600,
//       "rid": "room123",
//       "uid": "user123",
//       "title": "John's Room",
//       "coinall": 1000,
//       "coinrank": "gold",
//       "level": 5,
//       "beautyUid": 456,
//       "score": 500,
//       "nobleLevel": 3,
//       "headImgNormal": "https://example.com/normal.jpg",
//       "headImg": "https://example.com/head.jpg",
//       "coin": 500,
//       "diamond": 25.5,
//       "nextLevelNum": 2000,
//       "avatarFrameDressConfigId": 789,
//       "bubbleDressConfigId": 1011,
//       "thisLevelNum": 1000,
//       "rankLevel": 2,
//       "avatarFrame": "frame123",
//       "titleFrame": "title123",
//       "userType": 1,
//       "tags": {
//         "name": "VIP",
//         "color": "#FF0000",
//         "nameIcon": "vip_icon"
//       },
//       "fansNum": 10000
//     }
//   ],
//   "userList": [
//     {
//       "id": 124,
//       "userId": "user124",
//       // ... 跟上面一样的数据结构 ...
//     }
//   ],
//   "page": 1,
//   "totalPage": 10
// }
  /// - 调用时机：
  ///     1. 在房间页面点右上角搜索。
  void getUserSearch(String keyword, String type,
      {int page = 1, NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 进入房间
  /// URL: '/api/v1/room/action/inRoom'; //进入房间
  /// - 参数【queryParameters-路径参数类型】：
  ///     ruid: String 【房间房主的用户ID】
  ///     from: String? 【来源, 比如"search"，暂时无特别用处，先不记录】
  /// - 请求方式：POST
  /// - 返回值：InRoomEntity【进入房间结果】
  /// roomInfo : {"uid":"200000023","rid":"200000023","nickname":"愤怒的外套","avatar":"https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png","role":"0","check":0,"coinall":572471040,"coinrank":"38","beautyUid":null,"birthday":"","age":0,"sex":1,"headImg":"https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png","constellation":"","desc":"","coin":572471040,"diamond":5532094.0,"wealthLevel":38,"wealthThisLevelNum":1112695,"wealthNextLevelNum":1168500,"wealthThisLevelStartNum":998500,"charmLevel":0,"nobleLevel":null,"nobleLevelName":null,"mysteryMan":null,"listStealth":null,"fansNum":3,"followNum":0,"visitorNum":2,"userUsedAvatarFrame":null,"userUsedBubbledFrame":null,"userUsedCarFrame":"http://cos.partynow.chat/files/prod/2024-07-21/21-103ht1721569137736417007.svga","userUsedApproveBarFrame":null,"userUsedSoundWaveFrame":"http://cos.partynow.chat/files/dev/2024-07-23/17-103ht1721728787627647767.svga","userUsedTagFrame":null,"userUsedDesignationFrame":null,"avatarFrameDressConfigId":null,"bubbleDressConfigId":null,"carDressConfigId":30168,"approveBarDressConfigId":null,"soundWaveConfigId":134,"tagConfigId":null,"designationConfigId":null,"pure":0,"beautyAccountInfo":{"id":3,"beautyUid":"88888888","uid":"200000023","status":1,"effectiveTime":1721978361,"createdAt":1721891961,"updatedAt":1721891961,"wearStatus":2},"authType":null,"isGuildMember":0,"showRelationshipCard":null,"hiddenRelationship":null,"isBlack":null,"imgs":null,"imgsSmall":null,"tags":null,"affiliatedGuildName":null,"relationshipInfo":null,"giftHailTotalNum":null,"giftHailCompleteNum":null,"isConcern":null,"isNewBie":null}
  /// userInfo : {"nickname":"愤怒的外套","avatar":"https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png","headImg":"https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png","sex":"1","desc":"","uid":"200000023"}
  /// isFollow : "0"
  /// background : "https://s1.tjyuxi.xyz/2024-03-04/11-103ht1709521924010669387.jpg"
  /// soundList : [{"rid":"200000023","uid":"200000062","avatar":"https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png","nickname":"虔诚的金毛","sex":"1","volume":"0","seat":"88","rank":"0","avatarFrame":null,"soundWaveId":null,"wheatMsg":"","wheatImg":"https://s1.tjyuxi.xyz/dev/2023-11-29/17-103ht1701249711772920315.png"}]
  /// chatMsgList : []
  /// globalMsgList : []
  /// headline : {}
  /// topUser : []
  /// hasPwd : "0"
  /// role : "1"
  /// p : "0"
  /// isCloseChat : "1"
  /// freeSeatSwitch : "1"
  /// banUserSwitch : "2"
  /// welcomeSwitch : "1"
  /// tipContent : "网警提醒您：提倡绿色语音，严禁涉政、涉恐、涉黄、聚集闹事、返现等内容，平台将会24小时巡查。请勿参与直播间非官方奖励活动/游戏，切勿私下交易，以防受骗。"
  /// forbidDurations : ["300","600","1800"]
  /// redEnvelope : []
  /// onlineUserNum : "5"
  /// nobleUserNum : "0"
  /// roomType : "1"
  /// billboard : null
  /// bossInfo : null
  /// mcn : {"mcnId":null,"mcnName":null,"mcnCover":null,"presidentId":null,"presidentName":null,"presidentPic":null}
  /// - 调用时机：
  ///     1. 进入房间/重新连接房间立刻调用
  void postInRoom(String ruid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 离开房间
  /// URL: '/api/v1/room/action/leaveRoom'; //离开房间
  /// - 参数【表单参数】：
  ///     ruid: String 【房间房主的用户id】
  /// - 请求方式：POST
  /// - 返回值：void【无返回值】
  /// - 调用时机：
  ///     1. 离开房间时调用
  void postLeaveRoom(String ruid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 发送socket
  /// URL: '/api/v1/room/action/sendmsg'; //发送socket
  /// - 参数【表单参数】：
  ///     rid: String 【房间ID】
  ///     uri: String 【socket类型】具体看socket_info.txt的RoomSocketPort
  ///     body: String 【socket内容, 具体看socket_info.txt】
  /// - 请求方式：POST
  /// - 返回值：void【无返回值】
  /// - 调用时机：
  ///     1. 上麦下麦，切换麦序模式，开关房间欢迎消息，关闭公聊，禁止五级以下用户发言开关，闭麦，拉黑/取消拉黑 房间黑名单，锁定房间，解锁房间，清空魅力值，取消pk，禁言，踢人，邀请上麦，同意上麦邀请，送礼，清空库存礼物
  void postSendMsg(String rid, String uri, String body,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 创建房间(开播标签列表)
  /// URL: '/api/v1/room/action/labelList'; //开播标签列表
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GET
  /// - 返回值：List<RoomTagEntity>【开播标签列表】
  /// [{
//   "id": "string",
//   "name": "string",
//   "pic": "string",
//   "color": "string",
//   "picSmall": "string"
// }]
  /// - 调用时机：
  ///     1. 创建房间时调用
  void getRoomsCreateTagList(
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间设置海报【设置房间头像】
  /// URL: '/api/v1/room/action/setPoster'; //房间设置海报
  /// - 参数【queryParameters-路径参数类型】：
  ///     ruid: String 【房间房主的用户id】
  ///     poster: String 【海报图片URL】
  /// - 请求方式：POST
  /// - 返回值：bool【是否成功】
  /// - 调用时机：
  ///     1. 创建房间时调用
  ///     2. 更换房间头像时调用
  void roomSetPoster(String ruid, String poster,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间开播
  /// URL: '/api/v1/room/action/createLive'; //房间开播
  /// - 参数【表单参数】：
  ///     labelId: String 【开播标签ID】
  ///     title: String 【房间标题】
  ///     desc: String 【房间描述】
  ///     freeSeat: String 【自由麦序模式，如果关闭自由麦位则必须通过邀请上麦】1 开启 2关闭
  /// - 请求方式：POST
  /// - 返回值：bool【是否成功】
  /// - 调用时机：
  ///     1. 创建房间时调用
  void roomCreateLive(
      String labelId, String title, String desc, String freeSeat,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间黑名单列表
  /// URL: '/api/v1/room/action/lockInRoomList'; //房间黑名单列表
  /// - 参数【queryParameters-路径参数类型】：
  ///     rid: String 【房间ID】
  ///     page: int 【页码】
  ///     pageSize: int 【每页条数, 默认10】
  /// - 请求方式：GET
  /// - 返回值：List<RoomBlackListEntity>【房间黑名单列表】
  /// {
//   "total": "string",
//   "data": [
//     {
//       "uid": "string",
//       "danaId": "string",
//       "rid": "string",
//       "optNickname": "string",
//       "nickname": "string",
//       "avatar": "string",
//       "createAt": 0
//     }
//   ],
//   "page": "string",
//   "lastPage": "string",
//   "size": "string"
// }
  /// - 调用时机：
  ///     1. 在房间页面获取房间黑名单列表。
  void postBlacklist(String rid, int page,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 校验厅psd
  /// URL: '/api/v1/room/action/checkRoomPwd'; //校验厅psd
  /// - 参数【表单参数】：
  ///     ruid: String 【房间房主的用户ID】
  ///     pwd: String 【房间密码】
  /// - 请求方式：POST
  /// - 返回值：bool【是否成功】
  /// - 调用时机：
  ///     1. 进入房间时如果房间设置了密码则需要通过密码验证才能进入。
  void postCheckRoomPwd(String ruid, String pwd,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间管理员列表
  /// URL: '/api/v1/room/action/adminList'; //房间管理员列表
  /// - 参数【queryParameters-路径参数类型】：
  ///     rid: String 【房间房主的用户ID】
  ///     page: int 【页码】
  ///     pageSize: int 【每页条数, 默认10】
  /// - 请求方式：GET
  /// - 返回值：RoomManagerListEntity【房间管理员列表数据】
  /// {
//   "total": "string",       // Total number of managers (nullable string)
//   "data": [               // List of managers (nullable array)
//     {
//       "uid": "string",     // User ID (nullable string)
//       "danaId": "string", // Dana ID (nullable string)
//       "rid": "string",     // Room ID (nullable string)
//       "nickname": "string", // Manager's nickname (nullable string)
//       "avatar": "string",  // Avatar URL (nullable string)
//       "sort": 0            // Sorting order (nullable integer)
//     }
//   ],
//   "page": "string",       // Current page (nullable string)
//   "lastPage": "string",   // Last page (nullable string)
//   "size": "string"        // Page size (nullable string)
// }
  /// - 调用时机：
  ///     1. 房主在房间页面获取房间管理员列表。
  void getRoomAdminList(int page, String rid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间属性
  /// URL: '/api/v1/room/action/getRoomProperty'; //获取房间属性
  /// 【之前保存过的数据，房间结束了也要有】
  /// - 参数【queryParameters-路径参数类型】：
  ///     ruid: String 【房间房主的用户ID】
  /// - 请求方式：GET
  /// - 返回值：RoomPropertyEntity【房间属性数据】
  /// {
//   "room_notice": "string",        // Room notice text (nullable)
//   "welcome_content": "string",    // Welcome content (nullable)
//   "welcome_msg": "string",        // Welcome message (nullable)
//   "poster": "string",             // Poster image URL (nullable)
//   "password": "string",           // Room password (nullable)
//   "seat_layout": "string"         // Seat layout configuration (nullable)
// }
  /// - 调用时机：
  ///     1. 在开启房间对话框初始化时候获取房间属性。【主要获取poster】
  ///     2. 在房间页面获取房间属性。
  void getRoomProperty(String ruid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间属性修改
  /// key welcome_content欢迎语 room_notice公告
  /// URL: '/api/v1/room/action/setRoomProperty'; //设置房间属性
  /// - 参数【表单参数】：
  ///     ruid: String 【房间房主的用户ID】
  ///     val: String 【房间属性值】
  ///     key: String 【房间属性key】
  /// - 请求方式：POST
  /// - 返回值：bool【是否成功】
  /// - 调用时机：
  ///     1. 房主或管理员在房间页面设置房间属性。
  void postSetRoomProperty(String ruid, String val, String key,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间设置背景列表【获取默认背景列表，用户可以选择用哪张默认背景】
  /// URL: '/api/v1/room/action/getBackgroundSettings'; //获取房间背景列表
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GET
  /// - 返回值：List<RoomBackgroundEntity>【房间背景列表】
  /// [{id : 6
  /// name : "指定有效_未过期"
  /// url : "https://danachat-other.s3.eu-central-1.amazonaws.com/uploads/1736150491786-gpif8p"
  /// startAt : 1735660800000
  /// endAt : 1738245892000
  /// sort : 4
  /// status : "SHORT_VALID"}]
  /// - 调用时机：
  ///     1. 在房间页面获取房间背景列表。
  void getBackgroundList(
      {NetSuccessListCallback? onSuccess, NetErrorCallback? onError});

  /// 房间背景选择
  /// URL: '/api/v1/room/action/setBackground'; //房间背景设置
  /// - 参数【表单参数】：
  ///     ruid: String 【房间房主的用户ID】
  ///     backgroundId: String 【房间背景ID】
  /// - 请求方式：POST
  /// - 返回值：bool【是否成功】
  /// - 调用时机：
  ///     1. 在房间页面设置房间背景。
  void postSetBackground(String ruid, String backgroundId,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间禁言列表
  /// URL: '/api/v1/room/action/getForbidChatUserList'; //房间禁言列表
  /// - 参数【queryParameters-路径参数类型】：
  ///     ruid: String 【房间房主的用户ID】
  /// - 请求方式：GET
  /// - 返回值：RoomMuteEntity【房间禁言列表】
  /// {
//   "list": [
//     {
//       "uid": "user123",
//       "nickname": "MutedUser1",
//       "avatar": "https://example.com/avatar1.jpg",
//       "sex": "male"
//     },
//     {
//       "uid": "user456",
//       "nickname": "MutedUser2",
//       "avatar": "https://example.com/avatar2.jpg",
//       "sex": "female"
//     }
//   ]
// }
  /// - 调用时机：
  ///     1. 在房间页面获取房间禁言列表。
  void getForbidChatUserList(String ruid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间禁言列表删除
  /// URL: '/api/v1/room/action/delForbidUser'; //房间移除禁言用户
  /// - 参数【表单参数】：
  ///     ruid: String 【房间房主的用户ID】
  ///     tuid: String 【被禁言的用户ID】
  /// - 请求方式：POST
  /// - 返回值：bool【是否成功】
  /// - 调用时机：
  ///     1. 在房间禁言的人列表页面移除被禁言的用户，让用户可以发言。
  void postDelForbidUser(String ruid, String tuid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 关播
  /// URL: '/api/v1/room/action/closeLive'; //关播
  /// - 参数【表单参数】：
  ///     无参数
  /// - 请求方式：POST
  /// - 返回值：bool【是否成功】
  /// - 调用时机：
  ///     1. 在房间页面点击关播按钮时调用。
  void postRoomCloseLive(
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间用户资料卡查询
  /// URL: '/api/v1/account/user/getRoomUser'; //房间用户资料卡查询
  /// - 参数【queryParameters-路径参数类型】：
  ///     uid: String 【房间房主的用户ID】
  ///     rid: String 【房间ID】
  /// - 请求方式：GET
  /// - 返回值：OtherInfoEntity【房间用户资料卡数据】
  /// {
  /// uid : "104"
  /// rid : "1003192"
  /// nickname : "睿智的宝贝2"
  /// avatar : "https://s1.tjyuxi.xyz/dev/2024-05-23/10-103ht1716430883214583942.jpg"
  /// status : 1
  /// coinall : 7770082
  /// coinrank : "75"
  /// level : null
  /// beautyUid : null
  /// birthday : "1994-06-27"
  /// age : 30
  /// sex : 1
  /// score : null
  /// nobleLevel : null
  /// integral : null
  /// headImgNormal : "https://s1.tjyuxi.xyz/dev/2024-05-23/10-100ht1716431202630544458.jpg"
  /// headImg : "https://s1.tjyuxi.xyz/2023-08-18/16-103ht1692348059932094321.png"
  /// desc : ""
  /// coin : 0
  /// diamond : 0.0
  /// nextLevelNum : 8111400
  /// avatarFrameDressConfigId : 20
  /// bubbleDressConfigId : 26
  /// thisLevelNum : 7770082
  /// rankLevel : 0
  /// avatarFrame : ""
  /// titleFrame : ""
  /// userType : null
  /// fansNum : 0
  /// followNum : 0
  /// visitorNum : 0
  /// pure : 0
  /// payUrl : null
  /// constellation : null
  /// beautyAccountInfo : null
  /// authType : null
  /// isGuildMember : null
  /// isOfficialAccount : 0
  /// nobleLevelEndTime : null
  /// realNameType : null
  /// showRelationshipCard : null
  /// hiddenRelationship : null
  /// luckyCoin : 0
  /// authenticationType : null
  /// inRuid : null
  /// userStatus : null
  /// isBlack : null
  /// isConcern : 0
  /// imgs : null
  /// imgsSmall : null
  /// tags : [{"id":1,"tagName":"情感状态","tagColor":"0xFFFFF1F1","createdAt":0,"updatedAt":0,"selected":false},{"id":3,"tagName":"性格","tagColor":"0xFFF5F4FF","createdAt":0,"updatedAt":0,"selected":false},{"id":4,"tagName":"夜猫子","tagColor":"0xFFF5F4FF","createdAt":0,"updatedAt":0,"selected":true},{"id":5,"tagName":"今日单身","tagColor":"0xFFFFF1F1","createdAt":0,"updatedAt":0,"selected":true},{"id":6,"tagName":"母胎solo","tagColor":"0xFFFFF1F1","createdAt":0,"updatedAt":0,"selected":true},{"id":7,"tagName":"心里有人","tagColor":"0xFFFFF1F1","createdAt":0,"updatedAt":0,"selected":true},{"id":8,"tagName":"恋爱中","tagColor":"0xFFFFF1F1","createdAt":0,"updatedAt":0,"selected":true},{"id":9,"tagName":"等ta出现","tagColor":"0xFFFFF1F1","createdAt":0,"updatedAt":0,"selected":false},{"id":10,"tagName":"一言难尽","tagColor":"0xFFFFF1F1","createdAt":0,"updatedAt":0,"selected":false},{"id":11,"tagName":"人皮话多","tagColor":"0xFFF5F4FF","createdAt":0,"updatedAt":0,"selected":false},{"id":13,"tagName":"高冷","tagColor":"0xFFF5F4FF","createdAt":0,"updatedAt":0,"selected":false},{"id":14,"tagName":"社牛","tagColor":"0xFFF5F4FF","createdAt":0,"updatedAt":0,"selected":false},{"id":15,"tagName":"软萌","tagColor":"0xFFF5F4FF","createdAt":0,"updatedAt":0,"selected":false},{"id":16,"tagName":"社恐","tagColor":"0xFFF5F4FF","createdAt":0,"updatedAt":0,"selected":false},{"id":17,"tagName":"内向求撩","tagColor":"0xFFF5F4FF","createdAt":0,"updatedAt":0,"selected":false},{"id":18,"tagName":"声音","tagColor":"0xFFEFF8E5","createdAt":0,"updatedAt":0,"selected":false},{"id":19,"tagName":"暖男音","tagColor":"0xFFEFF8E5","createdAt":0,"updatedAt":0,"selected":false},{"id":20,"tagName":"萝莉音","tagColor":"0xFFEFF8E5","createdAt":0,"updatedAt":0,"selected":false},{"id":21,"tagName":"青叔音","tagColor":"0xFFEFF8E5","createdAt":0,"updatedAt":0,"selected":false},{"id":22,"tagName":"深夜电台","tagColor":"0xFFEFF8E5","createdAt":0,"updatedAt":0,"selected":false},{"id":23,"tagName":"大叔音","tagColor":"0xFFEFF8E5","createdAt":0,"updatedAt":0,"selected":false},{"id":24,"tagName":"女王音","tagColor":"0xFFEFF8E5","createdAt":0,"updatedAt":0,"selected":false},{"id":25,"tagName":"调皮音","tagColor":"0xFFEFF8E5","createdAt":0,"updatedAt":0,"selected":false},{"id":27,"tagName":"兴趣","tagColor":"0xFFFFF4FE","createdAt":0,"updatedAt":0,"selected":false},{"id":30,"tagName":"星座","tagColor":"0xFFFFF4FE","createdAt":0,"updatedAt":0,"selected":false},{"id":32,"tagName":"颜控","tagColor":"0xFFFFF4FE","createdAt":0,"updatedAt":0,"selected":false},{"id":34,"tagName":"足球","tagColor":"0xFFFFF4FE","createdAt":0,"updatedAt":0,"selected":false},{"id":36,"tagName":"声控","tagColor":"0xFFFFF4FE","createdAt":0,"updatedAt":0,"selected":false},{"id":37,"tagName":"桌游","tagColor":"0xFFFFF4FE","createdAt":0,"updatedAt":0,"selected":false},{"id":39,"tagName":"叫醒","tagColor":"0xFFFFF4FE","createdAt":0,"updatedAt":0,"selected":false},{"id":41,"tagName":"桌游","tagColor":"0xFFFFF4FE","createdAt":0,"updatedAt":0,"selected":false},{"id":43,"tagName":"心理咨询","tagColor":"0xFFFFF4FE","createdAt":0,"updatedAt":0,"selected":false},{"id":45,"tagName":"手游","tagColor":"0xFFFFF4FE","createdAt":0,"updatedAt":0,"selected":false},{"id":47,"tagName":"LOL","tagColor":"0xFFFFF4FE","createdAt":0,"updatedAt":0,"selected":false},{"id":49,"tagName":"电影","tagColor":"0xFFFFF4FE","createdAt":0,"updatedAt":0,"selected":false},{"id":51,"tagName":"音乐","tagColor":"0xFFFFF4FE","createdAt":0,"updatedAt":0,"selected":false},{"id":53,"tagName":"旅游","tagColor":"0xFFFFF4FE","createdAt":0,"updatedAt":0,"selected":false},{"id":55,"tagName":"健身","tagColor":"0xFFFFF4FE","createdAt":0,"updatedAt":0,"selected":false}]
  /// roomTitle : null
  /// poster : null
  /// affiliatedGuildName : null
  /// relationshipInfo : {"uid":"109","nickname":null,"headImg":null,"sex":null,"desc":null,"intimacy":0,"level":0,"type":1,"typeFormat":"兄弟","nextIntimacy":0,"diffIntimacy":0}
  /// giftHailTotalNum : 0
  /// giftHailCompleteNum : 0
// }
  /// - 调用时机：
  ///     1. 在房间在线列表点击用户头像打开用户对话框，需要展现此用户的资料卡。
  void getRoomUser(String uid, String rid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间管理添加
  /// URL: '/api/v1/room/action/adminAdd'; //房间管理添加
  /// - 参数【表单参数】：
  ///     rid: String 【房间房主用户ID】
  ///     tuid: String 【被添加为管理员的用户ID】
  /// - 请求方式：POST
  /// - 返回值：bool【是否成功】
  /// - 调用时机：
  ///     1. 在房间管理员列表点击添加管理员按钮，需要调用此接口添加管理员。
  void roomManagerAdd(String rid, String tuid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间管理删除
  /// URL: '/api/v1/room/action/adminDel'; //房间管理删除
  /// - 参数【表单参数】：
  ///     rid: String 【房间房主用户ID】
  ///     tuid: String 【被删除的管理员用户ID】
  /// - 请求方式：POST
  /// - 返回值：bool【是否成功】
  /// - 调用时机：
  ///     1. 在房间管理员列表点击删除管理员按钮，需要调用此接口删除管理员。
  void roomManagerDel(String rid, String tuid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 在线观众列表-进房时间
  /// URL: '/api/v1/room/action/onlineUser'; //房间在线观众列表-时间
  /// - 参数【queryParameters-路径参数类型】：
  ///     ruid: String 【房间房主用户ID】
  ///     score: String 【进房时间】
  /// - 请求方式：GET
  /// - 返回值：RoomOnlineMainModel【房间在线观众列表-时间】
  /// {
//   "score": "string",       // 分数/评分（字符串类型，可为空）
//   "num": "dynamic",        // 数量（动态类型，可能是数字或字符串，可为空）
//   "list": [                // 在线用户列表（数组，可为空）
//       // 下面是RoomOnlineModel的结构
//         {
//   "uid": "string",         // 用户ID（字符串，可为空）
//   "danaId": "string",      // Dana平台ID（字符串，可为空）
//   "rid": "string",         // 房间ID（字符串，可为空）
//   "nickname": "string",    // 用户昵称（字符串，可为空）
//   "title": "string",       // 用户称号（字符串，可为空）
//   "avatar": "string",      // 头像URL（字符串，可为空）
//   "status": 0,             // 状态（整数，可为空）
//   "coinrank": "string",    // 金币排名（字符串，可为空）
//   "level": "dynamic",      // 等级（动态类型，可为空）
//   "beautyUid": "dynamic",  // 美颜ID（动态类型，可为空）
//   "sex": 0,                // 性别（整数，0未知1男2女，可为空）
//   "score": 0,              // 分数（整数，可为空）
//   "nobleLevel": 0,         // 贵族等级（整数，可为空）
//   "headImgNormal": "dynamic", // 普通头像（动态类型，可为空）
//   "headImg": "dynamic",    // 头像（动态类型，可为空）
//   "desc": "dynamic",       // 描述（动态类型，可为空）
//   "coin": "dynamic",       // 金币数（动态类型，可为空）
//   "diamond": "dynamic",    // 钻石数（动态类型，可为空）
//   "nextLevelNum": "dynamic", // 下一级所需数值（动态类型，可为空）
//   "avatarFrameDressConfigId": "dynamic", // 头像框配置ID（动态类型，可为空）
//   "bubbleDressConfigId": "dynamic", // 气泡配置ID（动态类型，可为空）
//   "thisLevelNum": "dynamic", // 当前等级数值（动态类型，可为空）
//   "rankLevel": "dynamic",  // 排名等级（动态类型，可为空）
//   "avatarFrame": "string", // 头像框（字符串，可为空）
//   "titleFrame": "string",  // 称号框（字符串，可为空）
//   "userType": "dynamic",   // 用户类型（动态类型，可为空）
//   "wealthLevel": 0,        // 财富等级（整数，可为空）
//   "charmLevel": 0,         // 魅力等级（整数，可为空）
//   "country": "string",     // 国家（字符串，可为空）
//   "countryCode": "string", // 国家代码（字符串，可为空）
//   "role": "string",        // 角色（字符串，可为空）
// }
//   ]
// }
  /// - 调用时机：
  ///     1. 房间在线人数列表请求数据时需要。
  void roomOnlineUserByTime(String ruid, String score,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 在线观众列表-榜单
  /// URL: '/api/v1/room/action/topUser'; //房间在线观众列表-榜单
  /// - 参数【queryParameters-路径参数类型】：
  ///     ruid: String 【房间房主用户ID】
  /// - 请求方式：GET
  /// - 返回值：OnlineListRankUserEntity【房间在线观众列表-榜单】
  /// {
//   "list": [
//     {
//       "rid": "string",          // 房间ID
//       "uid": "string",          // 用户ID
//       "nickname": "string",     // 用户昵称
//       "avatar": "string",       // 用户头像URL
//       "sex": {},               // 性别（可能是对象，如{id: 1, name: '男'}）
//       "coinrank": "string",     // 金币排名
//       "score": 0,              // 分数
//       "rank": "string",        // 排名
//       "nobleLevel": 0,         // 贵族等级
//       "wealthLevel": 0,        // 财富等级
//       "charmLevel": 0,         // 魅力等级
//       "country": "string",     // 国家
//       "countryCode": "string", // 国家代码
//       "role": "string",        // 角色
//       "danaId": "string",      // Dana平台ID
//     }
//   ],
//   "userRank": {
//     "rid": "string",          // 用户所在房间ID
//     "uid": "string",          // 用户ID
//     "nickname": "string",     // 用户昵称
//     "avatar": "string",       // 用户头像URL
//     "sex": {},               // 性别（对象类型）
//     "coinrank": "string",     // 金币排名
//     "score": 0,              // 分数
//     "rank": "string",        // 排名
//     "diff": "string",        // 排名变化差值
//     "nobleLevel": 0          // 贵族等级
//   }
// }
  /// - 调用时机：
  ///     1. 房间在线人数列表请求数据时需要。【当方便更改排序方式】
  void roomOnlineUserByRank(String ruid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间开播状态
  /// URL: '/api/v1/room/action/isLive'; //房间开播状态
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GET
  /// - 返回值：Map<String, dynamic>【房间开播状态】
  /// {
  ///   "isLive": "0", // 0: 未开播, 1: 开播
  /// }
  /// - 调用时机：
  ///     1. 创建房间前先判断自己是不是已经有房间已经开播了。
  void roomLiveStatus(
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 获取麦位标签
  /// URL: '/api/v1/room/action/wheatLabel'; //获取麦位标签
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GET
  /// - 返回值：RoomMySeatTagEntity【麦位标签】
  /// {
//   "con": {
//     "msg": "string",          // 提示消息
//     "style_id": "string",     // 样式ID (使用JsonKey重命名)
//     "status": "string"        // 状态 0: 未开启, 1: 开启
//   },
//   "styleAry": [               // 样式数组
//     {
//       "id": "string",         // 样式ID
//       "img": "string",        // 图片URL
//       "expire": "string"      // 过期时间
//     }
//   ]
// }
  /// - 调用时机：
  ///     1. 在房间页面获取麦位标签。
  void roomWheatLabel(
      {NetSuccessCallback<RoomMySeatTagEntity>? onSuccess,
      NetErrorCallback? onError});

  /// 编辑麦位标签
  /// URL: '/api/v1/room/action/wheatLabelSave'; //编辑麦位标签
  /// - 参数【表单参数】：
  ///     rid: String 【房间房主用户ID】
  ///     status: String 【状态 0: 未开启, 1: 开启】
  ///     style_id: String 【样式ID】
  ///     msg: String 【提示消息】
  /// - 请求方式：POST
  /// - 返回值：bool【是否成功】
  void roomWheatLabelSave(
      String roomId, String status, String styleId, String msg,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 麦位封锁列表【查询被封锁了的麦位列表】
  /// URL: '/api/v1/room/action/wheatBlockade'; //麦位封锁列表
  /// - 参数【queryParameters-路径参数类型】：
  ///     ruid: String 【房间房主用户ID】
  /// - 请求方式：GET
  /// - 返回值：RoomSeatManagerEntity【麦位封锁列表】
  /// {
//   "list": [
//     {
//       "id": "string",         // 麦位ID
//       "status": "string"      // 状态 0: 未封锁, 1: 封锁
//     }
//   ]
// }
  /// - 调用时机：
  ///     1. 在房间页面获取麦位封锁列表。
  void roomWheatBlockade(String ruid,
      {NetSuccessCallback<RoomSeatManagerEntity>? onSuccess,
      NetErrorCallback? onError});

  /// 麦位封锁操作
  /// URL: '/api/v1/room/action/wheatBlockadeSave'; //麦位封锁操作
  /// - 参数【表单参数】：
  ///     rid: String 【房间房主用户ID】
  ///     bid: String 【麦位ID】
  ///     status: String 【要设置为新的状态 0: 未封锁, 1: 封锁】
  /// - 请求方式：POST
  /// - 返回值：bool【是否成功】
  /// - 调用时机：
  ///     1. 在房间页面点击封锁麦位按钮时调用。【封锁麦位】
  void roomWheatBlockadeSave(String ruid, String bid, String status,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间日榜值
  /// URL: '/api/v1/props/rank/getRoomWealthOfDay'; // 房间日榜值
  /// - 参数【queryParameters-路径参数类型】：
  ///     rid: String 【房间房主用户ID】
  /// - 请求方式：GET
  /// - 返回值：int【房间日榜值】
  /// - 调用时机：
  ///     1. 在房间页面获取房间日榜值。
  void roomDayRank(String uid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间标题修改
  /// URL: '/api/v1/room/action/modifyTitle'; // 房间标题修改
  /// - 参数【表单参数】：
  ///     roomId: String 【房间房主用户ID】
  ///     title: String 【房间标题】
  /// - 请求方式：POST
  /// - 返回值：bool【是否成功】
  /// - 调用时机：
  ///     1. 在房间页面修改房间标题时调用。
  void roomModifyTitle(String roomUid, String title,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 房间背包接口
  /// URL: '/api/v1/props/giftWall/v2/getGiftWallByUser'; //剩余库存
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GET
  /// - 返回值：GiftStockModel【剩余库存】
  /// {
  /// giftList : [{"id":613,"cid":99,"title":"小花朵","description":"123123","type":1,"price":10,"isShow":1,"status":1,"sort":0,"spic":"https://partynow.oss-cn-hongkong.aliyuncs.com/dev/2024-07-07/16-103ht1720339639747141095.jpeg","pic1x":"{\"url\":\"https:\\/\\/partynow.oss-cn-hongkong.aliyuncs.com\\/dev\\/2024-07-07\\/16-103ht1720339604179452687.jpeg\",\"width\":\"100\",\"height\":\"100\"}","pic2x":"{\"url\":\"https:\\/\\/partynow.oss-cn-hongkong.aliyuncs.com\\/dev\\/2024-07-07\\/16-103ht1720339613918331323.jpeg\",\"width\":\"100\",\"height\":\"100\"}","pic3x":"{\"url\":\"https:\\/\\/partynow.oss-cn-hongkong.aliyuncs.com\\/dev\\/2024-07-07\\/16-103ht1720339619518728672.jpeg\",\"width\":\"100\",\"height\":\"100\"}","room":null,"animation":"https://partynow.oss-cn-hongkong.aliyuncs.com/dev/2024-07-07/16-103ht1720339624772899807.jpeg","label":null,"intro":null,"introUrl":null,"numOptions":null,"memo":"{\"isMagicBox\":\"2\",\"MagicBoxGifts\":null,\"MagicExplicitBoxGifts\":null,\"MagicBoxTitle\":null,\"MagicBoxUrl\":null}","createdAt":1720147677066,"updatedAt":1720147677066,"animationExtra":"{\"isUpgrade\":0,\"upgradeItems\":[{\"triggerNum\":0,\"triggerUrl\":\"\",\"type\":\"\",\"url_md5\":\"\"},{\"triggerNum\":0,\"triggerUrl\":\"\",\"type\":\"\",\"url_md5\":\"\"},{\"triggerNum\":0,\"triggerUrl\":\"\",\"type\":\"\",\"url_md5\":\"\"}]}","animationExtraDto":null,"total":10,"hasDays":24}]
  /// diamondNum : 10
  /// }
  /// - 调用时机：
  ///     1. 在房间页面获取剩余库存。【比如有活动获得的礼物库存】
  void getGiftWallByUser(
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  /// 游戏列表
  /// URL: '/api/v1/party/tp/verify/getGameList'; //游戏列表
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GET
  /// - 返回值：List<GameListModel>【游戏列表】
  /// [{
//   "id": 0,               // 游戏记录ID (整数，可为null)
//   "gameId": "string",    // 游戏平台ID (字符串，可为null)
//   "gamePlatform": "string", // 游戏平台标识 (字符串，可为null)
//   "gameName": "string",  // 游戏名称 (字符串，可为null)
//   "gameIcon": "string",  // 游戏图标URL (字符串，可为null)
//   "gameLink": "string",  // 游戏链接 (字符串，可为null)
//   "scale": "string",     // 显示比例/尺寸 (字符串，可为null)
//   "seq": 0               // 排序序号 (整数，可为null)
// }]
  /// - 调用时机：
  ///     1. 在房间页面获取游戏列表。
  void verifyGetGameList(
      {NetSuccessCallback<List<GameListModel>> onSuccess,
      NetErrorCallback? onError});

  /// 游戏token【可以先写死，后面接第三方游戏再改，不影响验收】
  /// URL: '/api/v1/party/tp/verify/getToken'; //游戏token
  /// - 参数【queryParameters-路径参数类型】：
  ///     无参数
  /// - 请求方式：GET
  /// - 返回值：String【游戏token】
  /// - 调用时机：
  ///     1. 在房间页面获取游戏token。【游戏token，用于游戏链接的token】
  void verifyGetToken(
      {NetSuccessCallback<String>? onSuccess, NetErrorCallback? onError});

  /// 房间心跳
  /// URL: '/api/v1/room/action/heartbeat'; //房间心跳
  /// - 参数【queryParameters-路径参数类型】：
  ///     ruid: String? 【房间房主用户ID】
  ///     uid: String 【自己的用户ID】
  ///     mic: String? 【麦位ID，可为空】
  /// - 请求方式：POST
  /// - 返回值：bool【是否成功】
  /// - 调用时机：
  ///     1. 在房间页面每10秒发送一次心跳。【用于保持房间在线状态，防止被踢出房间】
  void sendHeart(String ruid, String uid,
      {String? mic,
      NetSuccessCallback<String>? onSuccess,
      NetErrorCallback? onError});

  ///移除房间黑名单
  ///(拉黑=1，拉出=2)
  /// URL: '/api/v1/room/action/unlockInRoom'; //房间黑名单
  /// - 参数【表单参数】：
  ///     rid: String 【房间房主用户ID】
  ///     toUid: String 【被拉黑的用户ID】
  ///     type: String 【拉黑=1，拉出=2】
  /// - 请求方式：POST
  /// - 返回值：bool【是否成功】
  /// - 调用时机：
  ///     1. 在房间黑名单列表点击移除按钮且确认移除时调用。
  void removeRoomBlack(String rid, String toUid, String type,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError});

  ///获取mic列表
  /// '/api/v1/room/admin/syncRoomUser'; //voiceList
  /// - 参数【queryParameters-路径参数类型】：
  ///     ruid: String 【房间房主用户ID】
  /// - 请求方式：GET
  /// - 返回值：List<SoundList>【麦位列表】
  /// [{
  /// rid : "200000023"
  /// uid : "200000062"
  /// avatar : "https://partynow-1327329234.cos.ap-hongkong.myqcloud.com/file/defalut_male.png"
  /// nickname : "虔诚的金毛"
  /// sex : "1"
  /// volume : "0"
  /// seat : "88"
  /// rank : "0"
  /// avatarFrame : null
  /// soundWaveId : null
  /// wheatMsg : ""
  /// wheatImg : "https://s1.tjyuxi.xyz/dev/2023-11-29/17-103ht1701249711772920315.png"
  /// }]
  /// - 调用时机：
  ///     1. 在房间页面获取麦位在线列表。
  void voiceList(String ruid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});
}
