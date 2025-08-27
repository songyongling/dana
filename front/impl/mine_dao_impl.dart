import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:encounter/config/dana_manager.dart';
import 'package:encounter/language/local.dart';
import 'package:encounter/model/common/user_num_model.dart';
import 'package:encounter/model/mine/country_entity.dart';
import 'package:encounter/model/mine/ext_user_model.dart';
import 'package:encounter/model/mine/medal_cate_model.dart';
import 'package:encounter/model/mine/medal_config_model.dart';
import 'package:encounter/model/mine/medal_model.dart';
import 'package:encounter/model/mine/mine_level_detail_entity.dart';
import 'package:encounter/model/mine/mine_noble_detail_entity.dart';
import 'package:encounter/model/mine/mine_spend_all_entity.dart';
import 'package:encounter/model/mine/tag_list_entity.dart';
import 'package:encounter/utils/dialog_utils.dart';
import 'package:encounter/utils/print_utils.dart';
import 'package:encounter/utils/toast_utils.dart';

import '../../http/http_utils.dart';
import '../../http/request_api.dart';
import '../../model/common/album_entity.dart';
import '../../model/common/relation_list_entity.dart';
import '../../model/mine/dress_data_entity.dart';
import '../../model/mine/mine_noble_config_entity.dart';
import '../mine_dao.dart';

class MineDaoImpl extends MineDao {
  factory MineDaoImpl() => _singleton;

  static MineDaoImpl get instance => MineDaoImpl();

  static final MineDaoImpl _singleton = MineDaoImpl._();

  MineDaoImpl._();

  @override
  void mineTagList(
      {NetSuccessCallback<List<TagListEntity>>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.post, RequestApi.mineTagList,
        onSuccess: (res) {
      List<TagListEntity> list = [];
      res?.forEach((item) {
        list.add(TagListEntity.fromJson(item));
      });
      onSuccess?.call(list);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void mineTagsModify(String tag_ids,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DialogUtils.pageLoading();
    DioUtils.instance.requestNetwork(Method.post, RequestApi.mineUpdateTag,
        params: {'tagIds': tag_ids}, onSuccess: (res) {
          DialogUtils.pageLoadingDismiss();
      onSuccess?.call(true);
    }, onError: (code, msg) {
        DialogUtils.pageLoadingDismiss();
      onError?.call(code, msg);
    });
  }

  @override
  void mineAlbumList(
      {NetSuccessCallback<AlbumEntity>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.post, RequestApi.mineAlbumList,
        onSuccess: (res) {
      AlbumEntity albumEntity = AlbumEntity.fromJson(res);
      onSuccess?.call(albumEntity);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void getCountry(
      {NetSuccessCallback<List<CountryEntity>>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.getCountry,
        onSuccess: (res) {
          List<CountryEntity> list = [];
          if(res is List){
            for(int i = 0; i < res.length; i ++){
              list.add(CountryEntity.fromJson(res[i]));
            }
          }
          onSuccess?.call(list);
        }, onError: (code, msg) {
          onError?.call(code, msg);
        });
  }

  @override
  void mineAlbumAdd(String imgs,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.post, RequestApi.mineAlbumAdd,
        params: {'imgUrl': imgs}, onSuccess: (res) {
      onSuccess?.call(true);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void mineAlbumDelete(String imgs,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.post, RequestApi.mineAlbumDelete,
        params: {'imgUrl': imgs}, onSuccess: (res) {
      onSuccess?.call(true);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void mineAlbumSort(String imgs,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.post, RequestApi.mineAlbumUpdate,
        params: {'imgUrl': imgs}, onSuccess: (res) {
      onSuccess?.call(true);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void mineUserTagList(
      {NetSuccessCallback<List<TagListEntity>>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.post, RequestApi.mineUserTagList,
        onSuccess: (res) {
      List<TagListEntity> list = [];
      res?.forEach((item) {
        list.add(TagListEntity.fromJson(item));
      });
      onSuccess?.call(list);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void getRelationList(String type, int page,
      {
        String? keyword,
        NetSuccessCallback<RelationListEntity>? onSuccess,
      NetErrorCallback? onError}) {
    var param = {
      "page": page,
      "pageSize": 10,
      'type': type};
    if(keyword!=null){
      param["keyword"] = keyword;
    }
    DioUtils.instance.requestNetwork(Method.post, RequestApi.mineRelationList,
        params: param, onSuccess: (res) {
      try{
        RelationListEntity relationListEntity = RelationListEntity.fromJson(res);
        onSuccess?.call(relationListEntity);
      }catch(e){
        encounterPrint(e);
      }
    });
  }

  @override
  void mineRelativeCount(
      {NetSuccessCallback<Map>? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.mineInfoCount,
        onSuccess: (res) {
      try {
        UserNumModel userNumModel = UserNumModel.fromJson(res);
        if(DanaManager().userNumObs.value!=null){
          num? followNum = userNumModel.concern;
          num? visitorNum = userNumModel.visitor;
          num? friendNum =  userNumModel.friends;
          num? fansNum = userNumModel.fans;
          if(visitorNum!=null){
            if((DanaManager().userNumObs.value?.visitor ?? 0) < visitorNum){
              DanaManager().userNumObs.value?.addVisitor = visitorNum - (DanaManager().userNumObs.value?.visitor ?? 0);
            }
            else if((DanaManager().userNumObs.value?.visitor ?? 0) > visitorNum){
              var space = (DanaManager().userNumObs.value?.visitor ?? 0) - visitorNum;
              if((DanaManager().userNumObs.value?.addVisitor ?? 0) != space){
                DanaManager().userNumObs.value?.addVisitor = (DanaManager().userNumObs.value?.addVisitor ?? 0) - space;
              }
            }
            if(DanaManager().userNumObs.value?.addVisitor == DanaManager().userNumObs.value?.visitor){
              DanaManager().userNumObs.value?.addVisitor = 0;
            }
            DanaManager().userNumObs.value?.addVisitor = max(DanaManager().userNumObs.value?.addVisitor ?? 0, 0);
          }
          if(friendNum!=null){
            if((DanaManager().userNumObs.value?.friends ?? 0) < friendNum){
              DanaManager().userNumObs.value?.addFriends = friendNum - (DanaManager().userNumObs.value?.friends ?? 0);
            }
            else if((DanaManager().userNumObs.value?.friends ?? 0) > friendNum){
              var space = (DanaManager().userNumObs.value?.friends ?? 0) - friendNum;
              if((DanaManager().userNumObs.value?.addFriends ?? 0) != space){
                DanaManager().userNumObs.value?.addFriends = (DanaManager().userNumObs.value?.addFriends ?? 0) - space;
              }
            }
            if(DanaManager().userNumObs.value?.addFriends == DanaManager().userNumObs.value?.friends){
              DanaManager().userNumObs.value?.addFriends = 0;
            }
            DanaManager().userNumObs.value?.addFriends = max(DanaManager().userNumObs.value?.addFriends ?? 0, 0);
          }
          if(fansNum!=null){
            if((DanaManager().userNumObs.value?.fans ?? 0) < fansNum){
              DanaManager().userNumObs.value?.addFans = fansNum - (DanaManager().userNumObs.value?.fans ?? 0);
            }
            else if((DanaManager().userNumObs.value?.fans ?? 0) > fansNum){
              var space = (DanaManager().userNumObs.value?.fans ?? 0) - fansNum;
              if((DanaManager().userNumObs.value?.addFans ?? 0) >= space){
                DanaManager().userNumObs.value?.addFans = (DanaManager().userNumObs.value?.addFans ?? 0) - space;
              }
            }
            if(DanaManager().userNumObs.value?.addFans == DanaManager().userNumObs.value?.fans){
              DanaManager().userNumObs.value?.addFans = 0;
            }
            DanaManager().userNumObs.value?.addFans = max(DanaManager().userNumObs.value?.addFans ?? 0, 0);
          }
          if(followNum!=null){
            if((DanaManager().userNumObs.value?.concern ?? 0) < followNum){
              DanaManager().userNumObs.value?.addConcern = followNum - (DanaManager().userNumObs.value?.concern ?? 0);
            }
            else if((DanaManager().userNumObs.value?.concern ?? 0) > followNum){
              var space = (DanaManager().userNumObs.value?.concern ?? 0) - followNum;
              if((DanaManager().userNumObs.value?.addConcern ?? 0) != space){
                DanaManager().userNumObs.value?.addConcern = (DanaManager().userNumObs.value?.addConcern ?? 0) - space;
              }
            }
            if(DanaManager().userNumObs.value?.addConcern == DanaManager().userNumObs.value?.concern){
              DanaManager().userNumObs.value?.addConcern = 0;
            }
            DanaManager().userNumObs.value?.addConcern = max(DanaManager().userNumObs.value?.addConcern ?? 0, 0);
          }
          DanaManager().userNumObs.value?.friends = userNumModel.friends;
          DanaManager().userNumObs.value?.concern = userNumModel.concern;
          DanaManager().userNumObs.value?.fans = userNumModel.fans;
          DanaManager().userNumObs.value?.visitor = userNumModel.visitor;
          DanaManager().userNumObs.refresh();
        }else{
          DanaManager().userNumObs.value = userNumModel;
        }
        DanaManager().saveUserNumData();
      }catch(e){

      }
      onSuccess?.call(res);
    });
  }

  @override
  void mineBackPack(String type,
      {NetSuccessCallback<List<DressDataEntity>>? onSuccess,
      NetErrorCallback? onError}) {
    // DialogUtils.pageLoading();
    DioUtils.instance.requestNetwork(Method.post, RequestApi.mineBackPack,
        params: {'type': type}, onSuccess: (res) {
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
  void backPackUpdate(num did, num status,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    DialogUtils.pageLoading();
    DioUtils.instance.requestNetwork(Method.post, RequestApi.mineBackPackUpdate,
        params: {'did': did, "status": status}, onSuccess: (res) {
          DialogUtils.pageLoadingDismiss();
      onSuccess?.call(true);
    },onError: (a,b){
          DialogUtils.pageLoadingDismiss();
        });
  }

  @override
  void fkDetail(String date, String state, String type, int page,
      {NetSuccessCallback<MineSpendAllEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(
        Method.post,RequestApi.getMyGoldList,
        queryParameters: {"page": page, "pageSize": 10},
        params: {'date': date, "state": state, "type": type}, onSuccess: (res) {
      MineSpendAllEntity mineSpendAllEntity = MineSpendAllEntity.fromJson(res);
      onSuccess?.call(mineSpendAllEntity);
    });
  }

  @override
  void levelDetail(
      {NetSuccessCallback<MineLevelDetailEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.mineLevelDetail,
        onSuccess: (res) {
      MineLevelDetailEntity mineLevelDetailEntity =
          MineLevelDetailEntity.fromJson(res);
      onSuccess?.call(mineLevelDetailEntity);
    });
  }

  @override
  void nobleDetail(
      {NetSuccessCallback<MineNobleDetailEntity>? onSuccess,
      NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.mineNobleDetail,
        onSuccess: (res) {
      MineNobleDetailEntity mineNobleDetailEntity =
          MineNobleDetailEntity.fromJson(res);
      onSuccess?.call(mineNobleDetailEntity);
    });
  }

  @override
  void nobleDetailConfig(
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    DioUtils.instance.requestNetwork(Method.get, RequestApi.mineNobleConfig,
        onSuccess: (res) {
      MineNobleConfigEntity mineNobleConfigEntity =
          MineNobleConfigEntity.fromJson(res);
      onSuccess?.call(mineNobleConfigEntity);
    });
  }

  @override
  void buyNoble(String num, String nobleLevel,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}) {
    FormData formData = FormData.fromMap({
      'num': num,
      "noble_level": nobleLevel,
    });
    DioUtils.instance.requestNetwork(Method.post, RequestApi.mineBuyNoble,
        params: formData, onSuccess: (res) {
      onSuccess?.call(res);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }


  @override
  void deleteAccount(String userId,
      {NetSuccessCallback<bool?>? onSuccess, NetErrorCallback? onError}){
    var map = {'userId': userId};
    DioUtils.instance.requestNetwork(Method.get, RequestApi.deleteUser,
        queryParameters: map, onSuccess: (res) {
          onSuccess?.call(res);
        }, onError: (code, msg) {
          onError?.call(code, msg);
        });
  }

  @override
  void extUserUpdate(String key,String value,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError}){
    var map = {'key': key,"value":value};
    DioUtils.instance.requestNetwork(
        Method.post,
        RequestApi.extUpdateUser,
        queryParameters: map, onSuccess: (res) {
          onSuccess?.call(res);
        }, onError: (code, msg) {
          onError?.call(code, msg);
        });
  }

  @override
  void extUserGet(String uid,
      {NetSuccessCallback<List<ExtUserModel>>? onSuccess, NetErrorCallback? onError}){
    var map = {'uid': uid};
    DioUtils.instance.requestNetwork(
        Method.get,
        showToast: false,
        RequestApi.extGetAll,
        queryParameters: map, onSuccess: (res) {
          List<ExtUserModel> list = [];
          if(res is List){
            list = ExtUserModel.fromJsonArray(res);
          }
        onSuccess?.call(list);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void checkForbidFollow(String uid,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError}){
    var map = {'uid': uid};
    DioUtils.instance.requestNetwork(
        Method.get,
        RequestApi.checkForbidFollow,
        queryParameters: map, onSuccess: (res) {
      onSuccess?.call(res ?? false);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void medalGetWear(String userId,int limit,
      {NetSuccessCallback<List<MedalModel>>? onSuccess,
        NetErrorCallback? onError,
        bool title = false,}){
    var map = {'userId': userId};
    if(limit > 0){
      map["limit"] = "${limit}";
    }
    DioUtils.instance.requestNetwork(
        Method.get,
        title ? RequestApi.medalTitleGetWear: RequestApi.medalGetWear,
        queryParameters: map, onSuccess: (res) {
      List<MedalModel> list = [];
      try{
        list = MedalModel.fromJsonArray(res);
      }catch(e){

      }
      onSuccess?.call(list);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void medalGetUserId(String userId,
      {NetSuccessCallback<List<MedalModel>>? onSuccess, NetErrorCallback? onError,
        bool title = false}){
    var map = {'userId': userId};
    DioUtils.instance.requestNetwork(
        Method.get,
        title ? RequestApi.medalTitleGetByUserId: RequestApi.medalGetByUserId,
        queryParameters: map, onSuccess: (res) {
      List<MedalModel> list = [];
      try{
        list = MedalModel.fromJsonArray(res);
      }catch(e){

      }
      onSuccess?.call(list);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void medalGetAll(int visitor,
      {NetSuccessCallback<MedalConfigModel>? onSuccess, NetErrorCallback? onError,
        bool title = false}){
    var map = {'visitor': visitor};
    DioUtils.instance.requestNetwork(
        Method.get,
        showToast: false,
        title ? RequestApi.medalTitleGetAll: RequestApi.medalGetAll,
        queryParameters: map, onSuccess: (res) {
      try{
        MedalConfigModel? model = MedalConfigModel.fromJson(res);
        if(model!=null){
          onSuccess?.call(model);
        }else{
          onError?.call("999", "");
        }
      }catch(e){
        encounterPrint("异常${e}");
      }
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void medalWear(List<int> list,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError,
        bool title = false}){
    var map = {'list': list};
    DioUtils.instance.requestNetwork(
        Method.post,
        title ? RequestApi.medalTitleWear : RequestApi.medalWear,
        params: map, onSuccess: (res) {
      onSuccess?.call(true);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void medalGetTab({NetSuccessCallback<List<MedalCateModel>>? onSuccess, NetErrorCallback? onError}){
    DioUtils.instance.requestNetwork(
        Method.get,
        showToast: false,
        RequestApi.medalGetTabList,
        queryParameters:{}, onSuccess: (res) {
      List<MedalCateModel> list = [];
      try{
        list = MedalCateModel.fromJsonArray(res);
      }catch(e){

      }
      onSuccess?.call(list);
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }

  @override
  void medalGetTabList(
      int tabId,
      int page,
      int visitor,
      {NetSuccessCallback<MedalConfigModel>? onSuccess, NetErrorCallback? onError,
        int? userStatus,
        int pageSize = 10,
        bool title = false}){
    var map = {'tabId': tabId,
      "page":page,
      "visitor":visitor,
      "pageSize":pageSize};
    if(userStatus!=null){
      map["userState"] = userStatus;
    }
    DioUtils.instance.requestNetwork(
        Method.get,
        title ? RequestApi.medalTitleGetList : RequestApi.medalGetList,
        queryParameters: map, onSuccess: (res) {
      onSuccess?.call(MedalConfigModel.fromJson(res));
    }, onError: (code, msg) {
      onError?.call(code, msg);
    });
  }
}


