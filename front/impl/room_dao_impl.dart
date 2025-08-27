import 'package:dio/dio.dart';
import 'package:encounter/dao/room_dao.dart';
import 'package:encounter/http/request_api.dart';
import 'package:encounter/model/room/game/game_list_model.dart';
import 'package:encounter/model/room/in_room_entity.dart';
import 'package:encounter/model/room/rank_keep_list_entity.dart';
import 'package:encounter/model/room/room_agora_token_entity.dart';
import 'package:encounter/model/room/room_background_entity.dart';
import 'package:encounter/model/room/room_black_list_entity.dart';
import 'package:encounter/model/room/room_fans_list_entity.dart';
import 'package:encounter/model/room/room_g_entity.dart';
import 'package:encounter/model/room/room_global_msg_entity.dart';
import 'package:encounter/model/room/room_history_gift_entity.dart';
import 'package:encounter/model/room/room_manager_list_entity.dart';
import 'package:encounter/model/room/room_mute_entity.dart';
import 'package:encounter/model/room/room_my_seat_tag_entity.dart';
import 'package:encounter/model/room/room_online_list_entity.dart';
import 'package:encounter/model/room/room_online_main_model.dart';
import 'package:encounter/model/room/room_property_entity.dart';
import 'package:encounter/model/room/room_red_packet_entity.dart';
import 'package:encounter/model/room/room_seat_manager_entity.dart';
import 'package:encounter/model/room/tab_room_banner_entity.dart';
import 'package:encounter/model/room/tab_room_guide_entity.dart';
import 'package:encounter/model/room/tab_room_list_entity.dart';
import 'package:encounter/model/room/user_search_entity.dart';
import 'package:encounter/model/room/world_rank_entity.dart';
import 'package:encounter/utils/dialog_utils.dart';
import 'package:encounter/utils/print_utils.dart';

import '../../http/http_utils.dart';
import '../../model/common/gift.dart';
import '../../model/common/other_info_entity.dart';
import '../../model/room/online_list_rank_user_entity.dart';
import '../../model/room/rank_list_entity.dart';
import '../../model/room/rank_top3_entity.dart';
import '../../model/room/room_rank_hour_entity.dart';
import '../../model/room/rooms_tag_list_entity.dart';

class RoomDaoImpl extends RoomDao {
  factory RoomDaoImpl() => _singleton;

  static RoomDaoImpl get instance => RoomDaoImpl();

  static final RoomDaoImpl _singleton = RoomDaoImpl._();

  RoomDaoImpl._();

  @override
  void getAgoraToken(String rid,
      {NetSuccessCallback<RoomAgoraTokenEntity>? onSuccess,
      NetErrorCallback? onError}) {
    var params = {'rid': rid};
    DioUtils().requestNetwork(Method.get, RequestApi.getChannelKey,
        queryParameters: params, onSuccess: (res) {
      RoomAgoraTokenEntity entity = RoomAgoraTokenEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  @override
  void getHomeBanners(
      {NetSuccessCallback<List<TabRoomBannerListEntity>>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.homeBanners,
        showToast: false,
        onSuccess: (res) {
      List<TabRoomBannerListEntity> bannerList = [];
      try{
        for(int i = 0; i < res.length; i ++){
          TabRoomBannerListEntity bannerListEntity = TabRoomBannerListEntity.fromJson(res[i]);
          bannerList.add(bannerListEntity);
        }
      }catch(e){

      }
      onSuccess?.call(bannerList);
    }, onError: onError);
  }

  @override
  void getRankTop3(
      {NetSuccessCallback<dynamic>? onSuccess,
        NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.getRankTop3,
        showToast: false,
        onSuccess: (res) {
          onSuccess?.call(res);
        }, onError: onError);
  }


  @override
  void getWealthRankByDay(
      String? rid, {NetSuccessCallback<List<UserInfoOfRank>>? onSuccess,
        NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.getWealthRankByDay,
        /// 限制索引19代表只需要20条数据
        queryParameters: {'limit': 19, ...rid != null && rid.isNotEmpty ? {'rid': rid} : {}},
        showToast: false,
        onSuccess: (res) {
          onSuccess?.call(listUserInfoOfRankFromJson(res));
        }, onError: onError);
  }

  @override
  void getWealthRankByWeek(
      String? rid, {NetSuccessCallback<List<UserInfoOfRank>>? onSuccess,
        NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.getWealthRankByWeek,
        /// 限制索引19代表只需要20条数据
        queryParameters: {'limit': 19, ...rid != null && rid.isNotEmpty ? {'rid': rid} : {}},
        showToast: false,
        onSuccess: (res) {
          onSuccess?.call(listUserInfoOfRankFromJson(res));
        }, onError: onError);
  }

  @override
  void getWealthRankByMonth(
      String? rid, {NetSuccessCallback<List<UserInfoOfRank>>? onSuccess,
        NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.getWealthRankByMonth,
        /// 限制索引19代表只需要20条数据
        queryParameters: {'limit': 19, ...rid != null && rid.isNotEmpty ? {'rid': rid} : {}},
        showToast: false,
        onSuccess: (res) {
          onSuccess?.call(listUserInfoOfRankFromJson(res));
        }, onError: onError);
  }

  @override
  void getCharmRankByDay(
      String? rid, {NetSuccessCallback<List<UserInfoOfRank>>? onSuccess,
        NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.getCharmRankByDay,
        /// 限制索引19代表只需要20条数据
        queryParameters: {'limit': 19, ...rid != null && rid.isNotEmpty ? {'rid': rid} : {}},
        showToast: false,
        onSuccess: (res) {
          onSuccess?.call(listUserInfoOfRankFromJson(res));
        }, onError: onError);
  }

  @override
  void getCharmRankByWeek(
      String? rid, {NetSuccessCallback<List<UserInfoOfRank>>? onSuccess,
        NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.getCharmRankByWeek,
        /// 限制索引19代表只需要20条数据
        queryParameters: {'limit': 19, ...rid != null && rid.isNotEmpty ? {'rid': rid} : {}},
        showToast: false,
        onSuccess: (res) {
          onSuccess?.call(listUserInfoOfRankFromJson(res));
        }, onError: onError);
  }

  @override
  void getCharmRankByMonth(
      String? rid, {NetSuccessCallback<List<UserInfoOfRank>>? onSuccess,
        NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.getCharmRankByMonth,
        /// 限制索引19代表只需要20条数据
        queryParameters: {'limit': 19, ...rid != null && rid.isNotEmpty ? {'rid': rid} : {}},
        showToast: false,
        onSuccess: (res) {
          onSuccess?.call(listUserInfoOfRankFromJson(res));
        }, onError: onError);
  }

  @override
  void getRoomRankByDay(
      String? rid, {NetSuccessCallback<List<UserInfoOfRank>>? onSuccess,
        NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.getRoomRankByDay,
        /// 限制索引19代表只需要20条数据
        queryParameters: {'limit': 19, ...rid != null && rid.isNotEmpty ? {'rid': rid} : {}},
        showToast: false,
        onSuccess: (res) {
          onSuccess?.call(listUserInfoOfRankFromJson(res));
        }, onError: onError);
  }

  @override
  void getRoomRankByWeek(
      String? rid, {NetSuccessCallback<List<UserInfoOfRank>>? onSuccess,
        NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.getRoomRankByWeek,
        /// 限制索引19代表只需要20条数据
        queryParameters: {'limit': 19, ...rid != null && rid.isNotEmpty ? {'rid': rid} : {}},
        showToast: false,
        onSuccess: (res) {
          onSuccess?.call(listUserInfoOfRankFromJson(res));
        }, onError: onError);
  }

  @override
  void getRoomRankByMonth(
      String? rid, {NetSuccessCallback<List<UserInfoOfRank>>? onSuccess,
        NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.getRoomRankByMonth,
        /// 限制索引19代表只需要20条数据
        queryParameters: {'limit': 19, ...rid != null && rid.isNotEmpty ? {'rid': rid} : {}},
        showToast: false,
        onSuccess: (res) {
          onSuccess?.call(listUserInfoOfRankFromJson(res));
        }, onError: onError);
  }

  @override
  void getHomeRoomList(int page, String act, String labelId,
      {NetSuccessCallback<TabRoomListEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get,
        "${RequestApi.homeRoomList}?page=$page&act=$act&labelId=$labelId",
        onSuccess: (res) {
      TabRoomListEntity entity = TabRoomListEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  @override
  void getUserSearch(String keyword, String type,
      {int page = 1,
      NetSuccessCallback<UserSearchEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get,
        "${RequestApi.userSearch}?keyword=$keyword&type=$type&page=$page&pageSize=10",
        onSuccess: (res) {
      UserSearchEntity entity = UserSearchEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  @override
  void getUserFansSearch(String keyword, String type,
      {int page = 1,
        NetSuccessCallback<UserSearchEntity>? onSuccess,
        NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get,
        "${RequestApi.userFansSearch}?keyword=$keyword&type=$type&page=$page&pageSize=10",
        onSuccess: (res) {
          UserSearchEntity entity = UserSearchEntity.fromJson(res);
          onSuccess?.call(entity);
        }, onError: onError);
  }

  @override
  void postInRoom(String ruid,
      {String? from,
      NetSuccessCallback<InRoomEntity>? onSuccess,
      NetErrorCallback? onError}) {
    Map<String, dynamic> map = {'ruid': ruid};
    if (from != null) {
      map["from"] = from;
    }
    var params = map;
    DioUtils().requestNetwork(Method.post, RequestApi.inRoom, params: params,
        onSuccess: (res) {
      InRoomEntity entity = InRoomEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  @override
  void postLeaveRoom(String ruid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var params = {'ruid': ruid};
    DioUtils().requestNetwork(Method.post, RequestApi.leaveRoom,
        params: params, onSuccess: onSuccess, onError: onError);
  }

  @override
  void postSendMsg(String rid, String uri, String body,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var params = {'rid': rid, "uri": uri, "body": body};
    DioUtils().requestNetwork(Method.post, RequestApi.roomSendSocketMsg,
        params: params, onSuccess: onSuccess, onError: onError);
  }

  @override
  void getRoomsCreateTagList(
      {NetSuccessCallback<RoomsTagListEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.roomsGetTagList,
        onSuccess: (res) {
      RoomsTagListEntity roomsTagListEntity = RoomsTagListEntity.fromJson(res);
      onSuccess?.call(roomsTagListEntity);
    }, onError: onError);
  }

  @override
  void roomSetPoster(String ruid, String poster,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.post, RequestApi.roomsSetPoster,
        params: {"ruid": ruid, 'poster': poster}, onSuccess: (res) {
      onSuccess?.call(true);
    }, onError: onError);
  }

  @override
  void roomCreateLive(
      String labelId, String title, String desc, String freeSeat,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var params = {
      'labelId': labelId,
      'title': title,
      'desc': desc,
      "freeSeat": freeSeat
    };
    DioUtils().requestNetwork(Method.post, RequestApi.roomsCreateLive,
        params: params, onSuccess: (res) {
      onSuccess?.call(true);
    }, onError: onError);
  }

  @override
  void postBlacklist(String rid, int page,
      {NetSuccessCallback<RoomBlackListEntity>? onSuccess,
      NetErrorCallback? onError}) {
    var params = {'rid': rid,"page":page,"pageSize":10};
    DioUtils().requestNetwork(Method.get, RequestApi.roomBlacklist,
        queryParameters: params, onSuccess: (res) {
      try{
        RoomBlackListEntity entity = RoomBlackListEntity.fromJson(res);
        onSuccess?.call(entity);
      }catch(e){

      }
    }, onError: onError);
  }

  @override
  void postCheckRoomPwd(String ruid, String pwd,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    DialogUtils.pageLoading();
    var param = {'ruid': ruid, 'pwd': pwd};
    print(param);
    DioUtils().requestNetwork(Method.post, RequestApi.checkRoomPwd,
        params: param, onSuccess: (res) {
          DialogUtils.pageLoadingDismiss();
      onSuccess?.call(res);
    }, onError: (code,msg){
          DialogUtils.pageLoadingDismiss();
          onError?.call(code,msg);
        });
  }

  @override
  void getRoomAdminList(int page, String rid,
      {NetSuccessCallback<RoomManagerListEntity>? onSuccess,
      NetErrorCallback? onError}) {
    var params = {'rid': rid,"page":page,"pageSize":10};
    DioUtils().requestNetwork(Method.get, RequestApi.roomAdminList,
        queryParameters: params,
        onSuccess: (res) {
      RoomManagerListEntity entity = RoomManagerListEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  // 房间属性
  @override
  void getRoomProperty(String ruid,
      {NetSuccessCallback<RoomPropertyEntity>? onSuccess,
      NetErrorCallback? onError}) {
    var params = {'ruid': ruid};
    DioUtils().requestNetwork(Method.get, RequestApi.roomGetProperty,
        queryParameters: params, onSuccess: (res) {
      RoomPropertyEntity entity = RoomPropertyEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  //
  @override
  void postSetRoomProperty(String ruid, String val, String key,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var params = {'ruid': ruid, "val": val, 'key': key};
    DioUtils().requestNetwork(Method.post, RequestApi.roomSetRoomProperty,
        params: params, onSuccess: (res) {
      onSuccess?.call(true);
    }, onError: onError);
  }

  @override
  void getBackgroundList({NetSuccessListCallback<RoomBackgroundEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.roomGetBackgroundList, onSuccess: (res) {
      List<RoomBackgroundEntity> list = [];
      try{
        for (Map<String,dynamic> json in res["list"] ?? []) {
          RoomBackgroundEntity entity = RoomBackgroundEntity.fromJson(json);
          list.add(entity);
        }
      }catch(e){

      }
      onSuccess?.call(list);
    }, onError: onError);
  }

  @override
  void postSetBackground(String ruid, String backgroundId,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var params = {'ruid': ruid, 'backgroundId': backgroundId};
    DioUtils().requestNetwork(Method.post, RequestApi.roomSetBackground,
        params: params, onSuccess: (res) {
      onSuccess?.call(true);
    }, onError: onError);
  }

  @override
  void getForbidChatUserList(String ruid,
      {NetSuccessCallback<RoomMuteEntity>? onSuccess,
      NetErrorCallback? onError}) {
    var params = {'ruid': ruid};
    DioUtils().requestNetwork(Method.get, RequestApi.roomGetForbidChatUserList,
        queryParameters: params, onSuccess: (res) {
      RoomMuteEntity entity = RoomMuteEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  @override
  void postDelForbidUser(String ruid, String tuid,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var params = FormData.fromMap({'ruid': ruid, 'tuid': tuid, "type": "1"});
    DioUtils().requestNetwork(Method.post, RequestApi.roomDelForbidUser,
        params: params, onSuccess: (res) {
      onSuccess?.call(true);
    }, onError: onError);
  }

  @override
  void getGlobalMsgList(String seconds,
      {String replace = "0",
      NetSuccessCallback<RoomGlobalMsgEntity>? onSuccess,
      NetErrorCallback? onError}) {
    var params = {'seconds': seconds, 'replace': replace};
    DioUtils().requestNetwork(Method.get, RequestApi.roomGetGlobalMsgList,
        queryParameters: params, onSuccess: (res) {
      RoomGlobalMsgEntity entity = RoomGlobalMsgEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  @override
  void postRoomCloseLive(
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.post, RequestApi.roomCloseLive,
        onSuccess: (res) {
      onSuccess?.call(true);
    }, onError: onError);
  }

  @override
  void getRoomUser(String uid, String rid,
      {NetSuccessCallback<OtherInfoEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.post, RequestApi.roomGetUserInfo,
        params: {'uid': uid, "rid": rid}, onSuccess: (res) {
          DialogUtils.pageLoadingDismiss();
      OtherInfoEntity roomPersonalDataEntity = OtherInfoEntity.fromJson(res);
      onSuccess?.call(roomPersonalDataEntity);
    }, onError: (a,b){
          DialogUtils.pageLoadingDismiss();
          onError?.call(a,b);
        });
  }

  @override
  void roomOnlineUserByTime(String ruid, String score,
      {NetSuccessCallback<RoomOnlineMainModel>? onSuccess,
      NetErrorCallback? onError}) {
    var params = {'ruid': ruid, "score": score};
    DioUtils().requestNetwork(Method.get, RequestApi.roomOnlineUserByTime,
        queryParameters: params, onSuccess: (res) {
          RoomOnlineMainModel roomOnlineListEntity = RoomOnlineMainModel.fromJson(res);
      onSuccess?.call(roomOnlineListEntity);
    }, onError: onError);
  }

  @override
  void roomOnlineUserBy5(String ruid,
      {NetSuccessCallback<RoomOnlineListEntity>? onSuccess,
        NetErrorCallback? onError}) {
    var params = {'ruid': ruid};
    DioUtils().requestNetwork(Method.get, RequestApi.onlineTop5User,
        showToast: false,
        queryParameters: params, onSuccess: (res) {
          RoomOnlineListEntity roomOnlineListEntity =
          RoomOnlineListEntity.fromJson(res);
          onSuccess?.call(roomOnlineListEntity);
        }, onError: onError);
  }

  @override
  void roomOnlineUserByRank(String ruid,
      {NetSuccessCallback<OnlineListRankUserEntity>? onSuccess,
      NetErrorCallback? onError}) {
    var params = {'ruid': ruid};
    DioUtils().requestNetwork(Method.get, RequestApi.roomOnlineUserByRank,
        queryParameters: params, onSuccess: (res) {
      OnlineListRankUserEntity onlineListRankUserEntity =
          OnlineListRankUserEntity.fromJson(res);
      onSuccess?.call(onlineListRankUserEntity);
    }, onError: onError);
  }

  @override
  void postGetMySendGiftList(String rid,
      {NetSuccessCallback<List<RoomHistoryGiftEntity>>? onSuccess,
      NetErrorCallback? onError}) {
    // DioUtils().requestNetwork(Method.post, RequestApi.getMySendGiftList,
    //     params: {"rid": rid}, onSuccess: (res) {
    //   List<RoomHistoryGiftEntity> result = List<RoomHistoryGiftEntity>.from(
    //       res.map((x) => RoomHistoryGiftEntity.fromJson(x)));
    //   onSuccess?.call(result);
    // }, onError: onError);
  }

  @override
  void roomRankAll(String type,
      {NetSuccessCallback<RankListEntity>? onSuccess,
      NetErrorCallback? onError}) {
    var params = {'type': type};
    DioUtils().requestNetwork(Method.get, RequestApi.roomRankAll,
        queryParameters: params, onSuccess: (res) {
      RankListEntity rankListEntity = RankListEntity.fromJson(res);
      onSuccess?.call(rankListEntity);
    }, onError: onError);
  }

  @override
  void roomRankKeep(
      {NetSuccessCallback<RankKeepListEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.roomRankKeep,
        onSuccess: (res) {
      RankKeepListEntity rankKeepListEntity = RankKeepListEntity.fromJson(res);
      onSuccess?.call(rankKeepListEntity);
    }, onError: onError);
  }

  @override
  void roomLiveStatus(
      {NetSuccessCallback<Map<String, dynamic>>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.roomLiveStatus,
        onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: onError);
  }

  @override
  void roomManagerAdd(String rid, String tuid,
      {NetSuccessCallback<bool>? onSuccess,
        String type = "0",
        NetErrorCallback? onError}) {
    DialogUtils.pageLoading();
    DioUtils().requestNetwork(Method.post, RequestApi.roomManagerAdd,
        params: {
          'rid': rid,
          'type': type,
          "tuid": tuid}, onSuccess: (res) {
          DialogUtils.pageLoadingDismiss();
          onSuccess?.call(true);
    }, onError: (res,code){
          DialogUtils.pageLoadingDismiss();
          onError?.call(res,code);
        });
  }

  @override
  void roomManagerDel(String rid, String tuid,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DialogUtils.pageLoading();
    DioUtils().requestNetwork(Method.post, RequestApi.roomManagerDel,
        params: {'rid': rid, "tuid": tuid}, onSuccess: (res) {
          DialogUtils.pageLoadingDismiss();
      onSuccess?.call(true);
    }, onError: (code,msg){
          DialogUtils.pageLoadingDismiss();
          onError?.call(code,msg);
        });
  }

  @override
  void roomGetRobRedEnvelopeState(String rid,
      {NetSuccessCallback<RoomRedPacketEntity>? onSuccess,
      NetErrorCallback? onError}) {
    // DioUtils().requestNetwork(
    //     Method.post, RequestApi.roomGetRobRedEnvelopeState, params: {
    //   'rid': rid,
    // },
    //     onSuccess: (res) {
    //   RoomRedPacketEntity entity = RoomRedPacketEntity.fromJson(res);
    //   onSuccess?.call(entity);
    // }, onError: onError);
  }

  @override
  void roomGetChatSysMsg(String tm,
      {NetSuccessCallback<List>? onSuccess, NetErrorCallback? onError}) {
    Map<String, dynamic> params = {
      'tm': tm,
    };
    DioUtils().requestNetwork(Method.get, RequestApi.roomGetChatSysMsg,
        queryParameters: params, onSuccess: (res) {
      List result = res["list"] is List ? res["list"] : [];
      onSuccess?.call(result);
    }, onError: onError);
  }

  @override
  void roomWheatLabel(
      {NetSuccessCallback<RoomMySeatTagEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.post, RequestApi.roomWheatLabel,
        onSuccess: (res) {
      RoomMySeatTagEntity entity = RoomMySeatTagEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  @override
  void roomWheatLabelSave(
      String roomId, String status, String styleId, String msg,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    DioUtils()
        .requestNetwork(Method.post, RequestApi.roomWheatLabelSave, params: {
      'status': status,
      'style_id': styleId,
      'msg': msg,
      'rid': roomId,
    }, onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: onError);
  }

  @override
  void roomWheatBlockade(String ruid,
      {NetSuccessCallback<RoomSeatManagerEntity>? onSuccess,
      NetErrorCallback? onError}) {
    var params = {'rid': ruid};
    DioUtils().requestNetwork(Method.post, RequestApi.roomWheatBlockade,
        params: params, onSuccess: (res) {
      RoomSeatManagerEntity entity = RoomSeatManagerEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  @override
  void roomWheatBlockadeSave(String ruid, String bid, String status,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var params = {
      'rid': ruid,
      'bid': bid,
      'status': status,
    };
    DioUtils().requestNetwork(Method.post, RequestApi.roomWheatBlockadeSave,
        params: params, onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: onError);
  }


  @override
  void getRoomGames(String rid,
      {NetSuccessCallback<RoomGEntity>? onSuccess, NetErrorCallback? onError}) {
    // DioUtils().requestNetwork(Method.post, RequestApi.roomGames, params: {
    //   'rid': rid,
    // },
    //     onSuccess: (res) {
    //   RoomGEntity entity = RoomGEntity.fromJson(res);
    //   onSuccess?.call(entity);
    // }, onError: onError);
  }

  @override
  void roomDayRank(String rid, {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var formData = {'rid': rid};
    DioUtils().requestNetwork(Method.get, RequestApi.roomDayRank,
        showToast: false,
        queryParameters: formData, onSuccess: (res) {
          onSuccess?.call(res);
        }, onError: onError);
  }

  @override
  void roomModifyTitle(String roomUid, String title,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var params = {'roomId': roomUid, "title": title};
    DioUtils().requestNetwork(Method.post, RequestApi.roomModifyTitle,
        params: params, onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: onError);
  }

  @override
  void roomHomePageRec(
      {NetSuccessCallback<TabRoomGuideEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.roomHomePageRec,
        onSuccess: (res) {
      TabRoomGuideEntity entity = TabRoomGuideEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  @override
  void getGiftWallByUser(
      {NetSuccessCallback<GiftStockModel?>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.getGiftWallByUser,
        showToast: false,
        onSuccess: (res) {
          GiftStockModel? gift;
          try{
            gift = GiftStockModel.fromJson(res);
          }catch(e){
            encounterPrint(e);
          }
          onSuccess?.call(gift);
    }, onError: onError);
  }

  @override
  void verifyGetGameList({NetSuccessCallback<List<GameListModel>>? onSuccess, NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.verifyGetGameList,
        onSuccess: (res) {
          List<GameListModel> gameList = [];
          try{
            gameList = GameListModel.fromJsonArray(res);
          }catch(e){
            encounterPrint("解析游戏列表失败");
          }
          onSuccess?.call(gameList);
        }, onError: onError,showToast: false);
  }

  @override
  void verifyGetToken({NetSuccessCallback<String>? onSuccess, NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.verifyGetToken,
        showToast: false,
        onSuccess: (res) {
          onSuccess?.call(res);
        }, onError: onError);
  }

  @override
  void sendHeart(String ruid,String uid,
      {String? mic,NetSuccessCallback<String>? onSuccess,
        NetErrorCallback? onError}){
    Map<String,dynamic> param = {
      "ruid":ruid,
      "uid":uid,
    };
    if(mic != null){
      param["mic"] = mic;
    }
    DioUtils().requestNetwork(Method.post, RequestApi.heartbeat,
        queryParameters:param,
        showToast:false,
        onSuccess: (res) {
          // encounterPrint("心跳发送成功 ${ruid} ${uid} ${mic}");
        }, onError: onError);
  }

  @override
  void removeRoomBlack(String rid,String toUid,
      String type,{NetSuccessCallback<bool>? onSuccess,
        NetErrorCallback? onError}){
    Map<String,dynamic> param = {
      "rid":rid,
      "toUid":toUid,
      "type":type,
    };
    DioUtils().requestNetwork(Method.post, RequestApi.roomRemoveBlack,
        params:param,
        showToast:false,
        onSuccess: (res){
          onSuccess?.call(res is bool?res:false);
        }, onError: onError);
  }


  @override
  void roomMicList(String rid,
      {NetSuccessCallback<List<String>>? onSuccess, NetErrorCallback? onError}){
    Map<String,dynamic> param = {"rid":rid,};
    DioUtils().requestNetwork(Method.get, RequestApi.roomMicList,
        queryParameters:param,
        showToast:false,
        onSuccess: (res){
          onSuccess?.call(res is List?(List<String>.from(res)):[]);
        }, onError: onError);
  }

  @override
  void roomSuperAdminInvite(String rid,String inviteUid,{NetSuccessCallback? onSuccess,
    NetErrorCallback? onError}){
    Map<String,dynamic> param = {"rid":rid,"inviteUid":inviteUid};
    DioUtils().requestNetwork(Method.post,
        RequestApi.roomSuperAdminInvite,
        queryParameters:param,
        onSuccess: (res){
          onSuccess?.call(res);
        }, onError: onError);
  }

  @override
  void roomSuperAdminList(String rid,{NetSuccessCallback? onSuccess,
    NetErrorCallback? onError}){
    Map<String,dynamic> param = {"rid":rid,};
    DioUtils().requestNetwork(Method.get,
        RequestApi.roomSuperAdminList,
        queryParameters:param,
        onSuccess: (res){
          onSuccess?.call(res);
        }, onError: onError);
  }

  @override
  void roomSuperAdminDel(String rid, String tuid,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DialogUtils.pageLoading();
    DioUtils().requestNetwork(Method.post, RequestApi.roomSuperAdminDel,
        params: {'rid': rid, "tuid": tuid}, onSuccess: (res) {
          DialogUtils.pageLoadingDismiss();
          onSuccess?.call(true);
        }, onError: (code,msg){
          DialogUtils.pageLoadingDismiss();
          onError?.call(code,msg);
        });
  }

  @override
  void roomSuperAdminSort(String rid,
  List<Map> sortList,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DialogUtils.pageLoading();
    DioUtils().requestNetwork(Method.post, RequestApi.roomSuperAdminSort,
        showToast: false,
        params: {'rid': rid,
                 "list": sortList}, onSuccess: (res) {
          DialogUtils.pageLoadingDismiss();
          onSuccess?.call(true);
        }, onError: (code,msg){
          DialogUtils.pageLoadingDismiss();
          onError?.call(code,msg);
        });
  }

  @override
  void roomFansList(String rid, int page,String keyword,
      {NetSuccessCallback<RoomFansListEntity>? onSuccess,
        NetErrorCallback? onError}){
    DioUtils().requestNetwork(Method.get, RequestApi.userFansSearch,
        showToast: false,
        queryParameters: {
          'rid': rid,
          'keyword':keyword,
          "page": page}, onSuccess: (res) {
          onSuccess?.call(RoomFansListEntity.fromJson(res));
        }, onError: (code,msg){
          onError?.call(code,msg);
        });
  }

  @override
  void roomShareFans(
      String rid,
      String uid,
      {NetSuccessCallback<bool>? onSuccess,
        NetErrorCallback? onError}){
    DialogUtils.pageLoading();
    DioUtils().requestNetwork(Method.get, RequestApi.userFansShare,
        queryParameters: {
          'rid': rid,
          'shareUid':uid}, onSuccess: (res) {
          DialogUtils.pageLoadingDismiss();
          onSuccess?.call(res is bool?res:true);
        }, onError: (code,msg){
          DialogUtils.pageLoadingDismiss();
          onSuccess?.call(false);
        });
  }

  @override
  void voiceList(String rid,{NetSuccessCallback<List<SoundList>>? onSuccess, NetErrorCallback? onError}){
    DioUtils().requestNetwork(Method.post, RequestApi.voiceList,
        params: {
          'rid': rid}, onSuccess: (res) {
          List<SoundList> list = [];
          try{
            for(var map in res){
              SoundList soundList = SoundList.fromJson(map);
              list.add(soundList);
            }
          }catch(e){
            encounterPrint(e);
          }
          onSuccess?.call(list);
        }, onError: (rec,code){
          onSuccess?.call([]);
        });
  }
}
