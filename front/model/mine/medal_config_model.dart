import 'package:encounter/model/mine/medal_cate_model.dart';
import 'package:encounter/model/mine/medal_model.dart';

class MedalConfigModel {
  MedalConfigModel({
      this.tabList,
     this.obtainNum,
    this.configList,});

  MedalConfigModel.fromJson(dynamic json) {
    if (json['tabList'] != null) {
      tabList = [];
      json['tabList'].forEach((v) {
        tabList?.add(MedalCateModel.fromJson(v));
      });
    }
    if (json['configList'] != null) {
      configList = [];
      json['configList'].forEach((v) {
        configList?.add(MedalModel.fromJson(v));
      });
    }
    obtainNum = json['obtainNum'];
  }
  List<MedalCateModel>? tabList;
  List<MedalModel>? configList;
  int? obtainNum;
}