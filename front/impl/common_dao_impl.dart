import 'dart:io';
import 'package:common_utils/common_utils.dart';
import 'package:dio/dio.dart';
import 'package:encounter/config/event.dart';
import 'package:encounter/http/http_utils.dart';
import 'package:encounter/language/local.dart';
import 'package:encounter/model/common/check_audit_entity.dart';
import 'package:encounter/model/common/dana_config_model.dart';
import 'package:encounter/model/common/dress_entity.dart';
import 'package:encounter/model/common/gift_entity.dart';
import 'package:encounter/model/common/gift_wall_entity.dart';
import 'package:encounter/model/common/homepage_popup_entity.dart';
import 'package:encounter/model/common/other_info_entity.dart';
import 'package:encounter/model/common/popup_entity.dart';
import 'package:encounter/model/common/user_info_agency_info.dart';
import 'package:encounter/model/common/user_info_count.dart';
import 'package:encounter/model/common/user_info_data.dart';
import 'package:encounter/model/common/user_info_gift_entity.dart';
import 'package:encounter/model/common/user_info_vehicle_entity.dart';
import 'package:encounter/model/room/tab_room_banner_entity.dart';
import 'package:encounter/page/tab/logic/tab_rooms_follow_logic.dart';
import 'package:encounter/utils/event_bus.dart';
import 'package:encounter/utils/print_utils.dart';
import 'package:encounter/utils/stream_utils.dart';
import 'package:encounter/utils/toast_utils.dart';
import 'package:get/get.dart' as gt;

import '../../config/sp_utils.dart';
import '../../http/request_api.dart';
import '../../model/common/gift_exhibition_list_entity.dart';
import '../../model/common/gift_wall_list_entity.dart';
import '../../model/common/repost_list_entity.dart';
import '../../model/mine/dress_data_entity.dart';
import '../../model/mine/mine_product_entity.dart';
import '../../model/room/rank_relation_list_entity.dart';
import '../../page/root_logic.dart';
import '../../utils/dialog_utils.dart';
import '../common_dao.dart';

class CommonDaoImpl extends CommonDao {
  factory CommonDaoImpl() => _singleton;

  static CommonDaoImpl get instance => CommonDaoImpl();

  static final CommonDaoImpl _singleton = CommonDaoImpl._();

  CommonDaoImpl._();

  @override
  void getUserInfo(
      {NetSuccessCallback<UserInfoData>? onSuccess,
      NetErrorCallback? onError,
      bool isLogin = false,bool reload = true}) {
    DioUtils.instance.requestNetwork(Method.post, RequestApi.getUserInfo,
        dialog: false, onSuccess: (res) {
      try{
        UserInfoData userInfoData = UserInfoData.fromJson(res);
        gt.Get.find<RootLogic>().userInfo.value = userInfoData;
        SpUtils().putUserInfo(userInfoData);
        onSuccess?.call(userInfoData);
      }catch(e){
        onError?.call("", "");
      }
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void sentCode(String mobile,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(
        Method.get, RequestApi.sentCodeByMailbox,
        queryParameters: {"username": mobile}, onSuccess: (res) {
      onSuccess?.call(true);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void uploadPic(String filePath,
      {NetSuccessCallback<String>? onSuccess,
      NetErrorCallback? onError}) async {
    DialogUtils.pageLoading();
    DioUtils.instance.requestNetwork(Method.post, RequestApi.uploadPic,
        contentType: true,
        params: FormData.fromMap({
          "file": await MultipartFile.fromFile(filePath, filename: "${DateTime.now().millisecondsSinceEpoch}.jpg"),
        }), onSuccess: (res) {
          DialogUtils.pageLoadingDismiss();
      String picUrl = res;
      onSuccess?.call(picUrl);
    }, onError: (a,b){
          DialogUtils.pageLoadingDismiss();
          onError?.call(a,b);
        });
  }

  // @override
  // void loginSetUserInfo(String sex, String nickname, String header_img,
  //     {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
  //   DioUtils.instance.requestNetwork(Method.post, RequestApi.setUserInfo,
  //       params: {'sex': sex, "nickname": nickname, "headImg": header_img},
  //       onSuccess: (res) {
  //         onSuccess?.call(true);
  //       }, onError: (code, msg) {
  //         onError?.call(code, msg);
  //       });
  // }
  @override
  void updateUerInfo(
      {bool isFirst = false,
      String? nickname,
      String? desc,
      String? sex,
      String? birthday,
      String? headImg,
        String? country,
      NetSuccessCallback<bool>? onSuccess,
      NetErrorCallback? onError}) {
    var map = <String, dynamic>{};
    if (!TextUtil.isEmpty(nickname)) {
      map['nickname'] = nickname;
    }
    if (!TextUtil.isEmpty(desc)) {
      map['desc'] = desc;
    }
    if (!TextUtil.isEmpty(sex)) {
      map['sex'] = sex;
    }
    if (!TextUtil.isEmpty(birthday)) {
      map['birthday'] = birthday;
    }
    if (!TextUtil.isEmpty(headImg)) {
      map['headImg'] = headImg;
    }
    if (!TextUtil.isEmpty(country)) {
      map['country'] = country;
    }
    DialogUtils.pageLoading();
    DioUtils.instance.requestNetwork(Method.post,
        isFirst ? RequestApi.setUserInfo : RequestApi.updateUserInfo,
        params: map, onSuccess: (res) {
      ToastUtils.show(Local.opSuccess.tr);
          DialogUtils.pageLoadingDismiss();
      onSuccess?.call(true);
    },onError: (a,b){
          DialogUtils.pageLoadingDismiss();
          onError?.call(a,b);
        });
  }

  @override
  void getGiftUpdate(
      {NetSuccessCallback<GiftEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(
      Method.get,
      showToast: false,
      RequestApi.giftUpdateV2,
      onSuccess: (res) {
        try{
          GiftEntity entity = GiftEntity.fromJson(res);
          onSuccess?.call(entity);
        }catch(e){
          encounterPrint(e);
        }
      },
      onError: onError,
    );
  }

  @override
  void getDressUpdate(
      {NetSuccessCallback<DressEntity>? onSuccess,
        NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(
      Method.get,
      showToast: false,
      RequestApi.dressV2,
      onSuccess: (res) {
        try{
          // 1座驾 2头像框 3聊天气泡 4入场动效 5声波 6标签 7称号
          DressEntity entity = DressEntity.fromJson({"dress":res});
          onSuccess?.call(entity);
        }catch(e){
          encounterPrint(e);
        }
      },
      onError: onError,
    );
  }

  @override
  void followUid(String toUid, String status,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DialogUtils.pageLoading();
    DioUtils.instance.requestNetwork(Method.post, RequestApi.followUid,
        params: {'toUid': toUid, "status": status}, onSuccess: (res) {
          DialogUtils.pageLoadingDismiss();
      if (gt.Get.isRegistered<TabRoomsFollowLogic>()) {
        gt.Get.find<TabRoomsFollowLogic>().refreshData();
      }
      ///刷新房间关注
      Map map = {"uid": toUid, "status": status};
      StreamUtils().sendStreamSubscription(StreamT.follow, content: map);
      onSuccess?.call(true);

      ///刷新粉丝 关注 访客数量
      gt.Get.find<RootLogic>().request.getMineDao().mineRelativeCount(
          onSuccess: (res) {
        num concern = res["concern"];
        num fans = res["fans"];
        num visitor = res["visitor"];
        num friends = res["friends"];
        UserInfoData? userInfoData = gt.Get.find<RootLogic>().userInfo.value;
        gt.Get.find<RootLogic>().userInfo.value = userInfoData?.copyWith(
            fansNum: fans, visitorNum: visitor, followNum: concern,friendNum: friends);
      });
    },onError: (res,code){
          DialogUtils.pageLoadingDismiss();
        });
  }

  @override
  void getReportList(
      {NetSuccessCallback<RepostListEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.getReportList,
        onSuccess: (res) {
      RepostListEntity repostListEntity = RepostListEntity.fromJson(res);
      onSuccess?.call(repostListEntity);
    });
  }

  @override
  void reportAdd(String reason, String content, String dataId, String pic,
      {NetSuccessCallback<String>? onSuccess, NetErrorCallback? onError}) {
    Map data = {
      'reason': reason,
      "content": content,
      "data_id": dataId,
      "pic": pic
    };
    DioUtils.instance.requestNetwork(Method.post, RequestApi.reportAdd,
        params: data, onSuccess: (res) {
      if(res is String){
        onSuccess?.call(res);
      }else{
        onSuccess?.call("Report Successful");
      }
    });
  }

  @override
  void visitorAdd(String tuid,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.post, RequestApi.visitorAdd,
        params: {'tuid': tuid}, onSuccess: (res) {
      onSuccess?.call(true);
    });
  }

  @override
  void getRoomUserDetail(String uid,
      {NetSuccessCallback<OtherInfoEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.post, RequestApi.getRoomUserDetail,
        params: {'tuid': uid}, onSuccess: (res) {
      OtherInfoEntity entity = OtherInfoEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  @override
  void getUserInfoCount(String uid,
      {NetSuccessCallback<UserInfoCount>? onSuccess,
        NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.userInfoCount,
        queryParameters: {'uid': uid}, onSuccess: (res) {
          UserInfoCount entity = UserInfoCount.fromJson(res);
          onSuccess?.call(entity);
        }, onError: onError);
  }

  @override
  void getUserInfoAgencyInfo(String uid, {NetSuccessCallback<UserInfoAgencyInfo>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.userInfoAgencyInfo,
        queryParameters: {'uid': uid}, onSuccess: (res) {
          if (res != null) {
            UserInfoAgencyInfo entity = UserInfoAgencyInfo.fromJson(res);
            onSuccess?.call(entity);
          }
        }, onError: onError);
  }

  @override
  void getUserVehicle(String uid, {NetSuccessCallback<List<UserInfoVehicleEntity>>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.userInfoVehicle,
        queryParameters: {'uid': uid}, onSuccess: (res) {
          print(res);
          List<UserInfoVehicleEntity> temp = [];
          for(Map<String, dynamic> element in res ?? []) {
            UserInfoVehicleEntity entity = UserInfoVehicleEntity.fromJson(element);
            temp.add(entity);
          }
          onSuccess?.call(temp);
        }, onError: onError);
  }

  @override
  void getUserHeadwear(String uid, {NetSuccessCallback<List<UserInfoVehicleEntity>>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.userInfoHeadwear,
        queryParameters: {'uid': uid}, onSuccess: (res) {
          List<UserInfoVehicleEntity> temp = [];
          for(Map<String, dynamic> element in res ?? []) {
            UserInfoVehicleEntity entity = UserInfoVehicleEntity.fromJson(element);
            temp.add(entity);
          }
          onSuccess?.call(temp);
        }, onError: onError);
  }

  @override
  void getUserGift(String uid, {NetSuccessCallback<List<UserInfoGiftEntity>>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.userInfoGift,
        queryParameters: {'uid': uid}, onSuccess: (res) {
          List<UserInfoGiftEntity> temp = [];
          for(Map<String, dynamic> element in res ?? []) {
            UserInfoGiftEntity entity = UserInfoGiftEntity.fromJson(element);
            temp.add(entity);
          }
          onSuccess?.call(temp);
        }, onError: onError);
  }

  @override
  void checkInRoom(String uid, {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.checkInRoom,
        queryParameters: {'uid': uid}, onSuccess: (res) {
          onSuccess?.call(res);
    }, onError: onError);
  }

  @override
  void getGiftWall(String tuid,
      {NetSuccessCallback<GiftWallEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.giftWall,
        queryParameters: {'tuid': tuid, 'type': 1, 'sort': 2},
        onSuccess: (res) {
      GiftWallEntity entity = GiftWallEntity.fromJson(res);
      onSuccess?.call(entity);
    }, onError: onError);
  }

  @override
  void decorationList(num type,
      {NetSuccessCallback<List<DressDataEntity>>? onSuccess,
      NetErrorCallback? onError}) {
    DialogUtils.pageLoading();
    DioUtils().requestNetwork(Method.post, RequestApi.decorationList,
        params: {'getType': type}, onSuccess: (res) {
          DialogUtils.pageLoadingDismiss();
      List<DressDataEntity> dataListEntity = [];
      res?.forEach((item) {
        dataListEntity.add(DressDataEntity.fromJson(item));
      });
      onSuccess?.call(dataListEntity);
    },onError: (a,b){
          DialogUtils.pageLoadingDismiss();
     });
  }

  @override
  void decorationGet(String did,
      {NetSuccessCallback<num>? onSuccess, NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.post, RequestApi.decorationGet,
        params: {'did': did}, onSuccess: (res) {
      if ('$res'.contains('diamondTotal')) {
        UserInfoData? userInfoData = gt.Get.find<RootLogic>().userInfo.value;
        if (userInfoData != null) {
          gt.Get.find<RootLogic>().userInfo.value =
              userInfoData.copyWith(diamond: res['diamondTotal']);
        }
        onSuccess?.call(res['diamondTotal']);
      }
    });
  }

  @override
  void getDiamondList(
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    String uri = Platform.isIOS
        ? RequestApi.getAppleDiamondList
        : RequestApi.getDiamondList;
    DioUtils.instance.requestNetwork(Method.get, uri, onSuccess: (res) {
      List<MineProductEntity> mineCoinDataList = [];
      res?.forEach((item) {
        mineCoinDataList.add(MineProductEntity.fromJson(item));
      });
      onSuccess?.call(mineCoinDataList);
    });
  }

  @override
  void orderCreate(String goodsId, String goodsType,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    String uri =
        Platform.isIOS ? RequestApi.appleOrderCreate : RequestApi.orderCreate;
    DioUtils.instance.requestNetwork(Method.post, uri,
        params: {'goodsId': goodsId, 'goodsType': 1}, onSuccess: (res) {
      onSuccess?.call(res);
    },onError: (a,b){
      onError?.call(a,b);
        });
  }

  @override
  void orderVerify(String orderId,
      String goodsId, String purchaseToken,String purchaseId,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var param = {
      'goodsId': goodsId,
      'orderId': orderId,
      'purchaseId': purchaseId,
      'purchaseToken': purchaseToken
    };
    String uri =
        Platform.isIOS ? RequestApi.appleOrderVerify : RequestApi.orderVerify;
    if(orderId.isEmpty){
      uri = Platform.isIOS ? RequestApi.appleOrderVerifyV2 : RequestApi.orderVerifyV2;
      param = {
        'goodsId': goodsId,
        'purchaseToken': purchaseToken,
        'goodsType': "1",
        'purchaseId': purchaseId,
      };
    }
    DioUtils.instance.requestNetwork(Method.post, uri,
        params: param,
        showToast: false,
        onSuccess: onSuccess,
        onError: onError);
  }

  @override
  void getGoldInfo({NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.getGoldInfo,
        showToast: false,
        onSuccess: (res) {
      num totalCoin = res["coinTotal"];
      num totalDiamond = res["diamondTotal"];
      bool isProxyUser = res["proxyUser"] ?? false;
      UserInfoData? userInfoData = gt.Get.find<RootLogic>().userInfo.value;
      if (userInfoData != null) {
        gt.Get.find<RootLogic>().userInfo.value =
            userInfoData.copyWith(coinall: totalCoin, diamond: totalDiamond,isProxyUser: isProxyUser);
        bus.emit(coinChange);
      }
      onSuccess?.call(res);
    }, onError: onError);
  }

  // @override
  // void getBlackList(
  //     {NetSuccessCallback<RoomBlacklistEntity>? onSuccess,
  //     NetErrorCallback? onError}) {
  //   DioUtils.instance.requestNetwork(Method.post, RequestApi.blackList,
  //       onSuccess: (res) {
  //     RoomBlacklistEntity entity = RoomBlacklistEntity.fromJson(res);
  //     onSuccess?.call(entity);
  //   });
  // }

  @override
  void diamondExchange(String diamond,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.post, RequestApi.diamondExchange,
        params: {'coin': diamond}, onSuccess: (res) {
      getGoldInfo();
      onSuccess?.call(true);
    },onError: onError);
  }

  @override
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
      NetErrorCallback? onError}) {
    // username: 姓名
    // idcard: 身份证
    // bankNo:银行卡
    // bankName: 开户行名称
    // bankProvince: 开户行所在省份
    // bankCity: 开户行所在市区
    // amount: 提现金额
    // mobile: 手机号
    // currency: 默认USD
    Map<String, dynamic>? params = {};
    params['username'] = username;
    params['idcard'] = idcard;
    params['bankNo'] = bankNo;
    params['bankName'] = bankName;
    params['bankProvince'] = bankProvince;
    params['bankCity'] = bankCity;
    params['amount'] = amount;
    params['mobile'] = mobile;
    params['currency'] = 'USD';
    print('${RequestApi.helipay}\n$params');
    DioUtils.instance.requestNetwork(Method.post, RequestApi.helipay,
        params: params, onSuccess: (res) {
      getGoldInfo();
      ToastUtils.show("申请成功");
      onSuccess?.call(true);
    });
  }

  @override
  void blackUpdate(String tuid, String type,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    // FormData formData = FormData.fromMap({'tuid': tuid, "type": type});
    DioUtils.instance.requestNetwork(Method.post, RequestApi.blackUpdate,
        params: {'tuid': tuid, "type": type}, onSuccess: (res) {
      onSuccess?.call(true);
    });
  }

  @override
  void getPopupList(
      {String? rid,
      NetSuccessCallback<List<PopupEntity>>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(
        Method.get, '${RequestApi.getPopupList}?rid=$rid', onSuccess: (res) {
      List list = res is List ? res : [];
      List<PopupEntity> result =
          list.map((e) => PopupEntity.fromJson(e)).toList();
      onSuccess?.call(result);
    }, onError: onError);
  }

  @override
  void getPayType(
      {NetSuccessCallback<Map<String, dynamic>>? onSuccess,
      NetErrorCallback? onError}) {
    // DioUtils.instance.requestNetwork(
    //     Method.get, RequestApi.getPayType, onSuccess: (res) {
    //   onSuccess?.call(res);
    // });
  }

  @override
  void appUpdate(String ver, String channel,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    var formData = {'version': ver, 'channel': channel};
    DioUtils.instance.requestNetwork(Method.get, RequestApi.appUpdate,
        queryParameters: formData, onSuccess: (res) {
      onSuccess?.call(res);
    },showToast: false);
  }

  @override
  void giftWallList(String uid,
      {NetSuccessCallback<GiftWallListEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.giftWallList,
        queryParameters: {'uid': uid}, onSuccess: (res) {
      GiftWallListEntity giftWallListEntity = GiftWallListEntity.fromJson(res);
      onSuccess?.call(giftWallListEntity);
    });
  }

  @override
  void getRelationRankList(
      {NetSuccessCallback<RankRelationListEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.relationList,
        onSuccess: (res) {
      RankRelationListEntity relationListEntity =
          RankRelationListEntity.fromJson(res);
      onSuccess?.call(relationListEntity);
    });
  }

  @override
  void getGiftExhibitionList(String uid,
      {NetSuccessCallback<GiftExhibitionListEntity>? onSuccess,
      NetErrorCallback? onError}) {
    FormData formData = FormData.fromMap({'uid': uid});
    DioUtils.instance.requestNetwork(Method.post, RequestApi.giftExhibitionList,
        params: formData, onSuccess: (res) {
      GiftExhibitionListEntity giftExhibitionListEntity =
          GiftExhibitionListEntity.fromJson(res);
      onSuccess?.call(giftExhibitionListEntity);
    }, onError: onError);
  }

  @override
  void getExhibitionAward(
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(
        Method.post, RequestApi.getGiftExhibitionAward, onSuccess: (res) {
      onSuccess?.call(true);
    }, onError: onError);
  }

  @override
  void getEmjo(
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}){
    DioUtils.instance.requestNetwork(
        Method.get, RequestApi.emjo,
        showToast: false,
        queryParameters: {"uid":gt.Get.find<RootLogic>().userInfo.value?.uid ?? ""},
        onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: onError);
  }

  @override
  void log(List<dynamic> maps,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}){
    DioUtils.instance.requestNetwork(
        Method.post, RequestApi.log,
        params: maps,
        showToast: false,
        onSuccess: (res) {
          onSuccess?.call(res);
        }, onError: onError);
  }

  ///2开屏 3房间 1首页
  @override
  void getCommonBanners(String type,
      {NetSuccessCallback<List<TabRoomBannerListEntity>>? onSuccess,
        NetErrorCallback? onError}) {
    DioUtils().requestNetwork(Method.get, RequestApi.commonBanners,
        queryParameters: {"type":type},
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
        },showToast: false, onError: onError);
  }

  @override
  void getDanaConfig(
      {NetSuccessCallback<DanaConfigModel?>? onSuccess,
        NetErrorCallback? onError}){
    DioUtils().requestNetwork(Method.get, RequestApi.commonConfig,
        onSuccess: (res) {
          DanaConfigModel? configModel;
          try{
            configModel = DanaConfigModel.fromJson(res);
          }catch(e){

          }
          onSuccess?.call(configModel);
        },showToast: false, onError: onError);
  }

  ///打开app
  @override
  void openApp(
      {NetSuccessCallback? onSuccess,
        NetErrorCallback? onError}){
    DioUtils().requestNetwork(Method.post, RequestApi.openApp,
        queryParameters: {},
        onSuccess:onSuccess,showToast: false, onError: onError);
  }
}
