
import 'gift_entity.dart';

/// giftList : [{"id":613,"cid":99,"title":"小花朵","description":"123123","type":1,"price":10,"isShow":1,"status":1,"sort":0,"spic":"https://partynow.oss-cn-hongkong.aliyuncs.com/dev/2024-07-07/16-103ht1720339639747141095.jpeg","pic1x":"{\"url\":\"https:\\/\\/partynow.oss-cn-hongkong.aliyuncs.com\\/dev\\/2024-07-07\\/16-103ht1720339604179452687.jpeg\",\"width\":\"100\",\"height\":\"100\"}","pic2x":"{\"url\":\"https:\\/\\/partynow.oss-cn-hongkong.aliyuncs.com\\/dev\\/2024-07-07\\/16-103ht1720339613918331323.jpeg\",\"width\":\"100\",\"height\":\"100\"}","pic3x":"{\"url\":\"https:\\/\\/partynow.oss-cn-hongkong.aliyuncs.com\\/dev\\/2024-07-07\\/16-103ht1720339619518728672.jpeg\",\"width\":\"100\",\"height\":\"100\"}","room":null,"animation":"https://partynow.oss-cn-hongkong.aliyuncs.com/dev/2024-07-07/16-103ht1720339624772899807.jpeg","label":null,"intro":null,"introUrl":null,"numOptions":null,"memo":"{\"isMagicBox\":\"2\",\"MagicBoxGifts\":null,\"MagicExplicitBoxGifts\":null,\"MagicBoxTitle\":null,\"MagicBoxUrl\":null}","createdAt":1720147677066,"updatedAt":1720147677066,"animationExtra":"{\"isUpgrade\":0,\"upgradeItems\":[{\"triggerNum\":0,\"triggerUrl\":\"\",\"type\":\"\",\"url_md5\":\"\"},{\"triggerNum\":0,\"triggerUrl\":\"\",\"type\":\"\",\"url_md5\":\"\"},{\"triggerNum\":0,\"triggerUrl\":\"\",\"type\":\"\",\"url_md5\":\"\"}]}","animationExtraDto":null,"total":10,"hasDays":24}]
/// diamondNum : 10

class GiftStockModel {
  GiftStockModel({
    this.giftList,
    this.diamondNum,});

  GiftStockModel.fromJson(dynamic json) {
    if (json['giftList'] != null) {
      giftList = [];
      json['giftList'].forEach((v) {
        giftList?.add(Gift.fromJson(v));
      });
    }
    diamondNum = json['diamondNum'];
  }
  List<Gift>? giftList;
  num? diamondNum;
}

/// id : 613
/// cid : 99
/// title : "小花朵"
/// description : "123123"
/// type : 1
/// price : 10
/// isShow : 1
/// status : 1
/// sort : 0
/// spic : "https://partynow.oss-cn-hongkong.aliyuncs.com/dev/2024-07-07/16-103ht1720339639747141095.jpeg"
/// pic1x : "{\"url\":\"https:\\/\\/partynow.oss-cn-hongkong.aliyuncs.com\\/dev\\/2024-07-07\\/16-103ht1720339604179452687.jpeg\",\"width\":\"100\",\"height\":\"100\"}"
/// pic2x : "{\"url\":\"https:\\/\\/partynow.oss-cn-hongkong.aliyuncs.com\\/dev\\/2024-07-07\\/16-103ht1720339613918331323.jpeg\",\"width\":\"100\",\"height\":\"100\"}"
/// pic3x : "{\"url\":\"https:\\/\\/partynow.oss-cn-hongkong.aliyuncs.com\\/dev\\/2024-07-07\\/16-103ht1720339619518728672.jpeg\",\"width\":\"100\",\"height\":\"100\"}"
/// room : null
/// animation : "https://partynow.oss-cn-hongkong.aliyuncs.com/dev/2024-07-07/16-103ht1720339624772899807.jpeg"
/// label : null
/// intro : null
/// introUrl : null
/// numOptions : null
/// memo : "{\"isMagicBox\":\"2\",\"MagicBoxGifts\":null,\"MagicExplicitBoxGifts\":null,\"MagicBoxTitle\":null,\"MagicBoxUrl\":null}"
/// createdAt : 1720147677066
/// updatedAt : 1720147677066
/// animationExtra : "{\"isUpgrade\":0,\"upgradeItems\":[{\"triggerNum\":0,\"triggerUrl\":\"\",\"type\":\"\",\"url_md5\":\"\"},{\"triggerNum\":0,\"triggerUrl\":\"\",\"type\":\"\",\"url_md5\":\"\"},{\"triggerNum\":0,\"triggerUrl\":\"\",\"type\":\"\",\"url_md5\":\"\"}]}"
/// animationExtraDto : null
/// total : 10
/// hasDays : 24
