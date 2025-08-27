import 'package:encounter/model/mine/country_entity.dart';
import 'package:encounter/model/mine/ext_user_model.dart';

import '../http/http_utils.dart';
import '../model/common/album_entity.dart';
import '../model/common/relation_list_entity.dart';
import '../model/mine/tag_list_entity.dart';

// todo 这里所有的文档注释都是没有经过二次检查的
abstract class MineDao {
  ///获取标签列表
  /// URL: '/api/v1/account/user/getTags'; //标签列表所有
  /// - 参数：无
  /// - 请求方式：POST
  /// - 返回值：List<TagListEntity>
  /// [{
  /// id : 1
  /// tagName : "情感状态"
  /// tagColor : "0xFFFFF1F1"
  /// selected : true
  /// }]
  /// - 调用时机：
  ///     1. 加载所有可用标签列表时
  void mineTagList(
      {NetSuccessCallback<List<TagListEntity>>? onSuccess,
      NetErrorCallback? onError});

  ///获取当前用户标签列表
  /// URL: '/api/v1/account/user/getUserTags'; //当前用户标签列表
  /// - 参数：无
  /// - 请求方式：GET
  /// - 返回值：List<TagListEntity>
  /// [{
  /// id : 1
  /// tagName : "情感状态"
  /// tagColor : "0xFFFFF1F1"
  /// selected : true
  /// }]
  /// - 调用时机：
  ///     1. 加载当前用户已选择的标签列表时
  // void mineUserTagList(
  //     {NetSuccessCallback<List<TagListEntity>>? onSuccess,
  //     NetErrorCallback? onError});

  ///修改用户标签
  /// URL: '/api/v1/account/user/updateUserTag'; //编辑用户标签
  /// - 参数【params-请求体参数类型】：
  ///     tagIds: 标签ID列表，类型String（逗号分隔的ID字符串）
  /// - 请求方式：POST
  /// - 返回值：bool
  /// - 调用时机：
  ///     1. 用户更新自己的标签选择时
  // void mineTagsModify(String tag_ids,
  //     {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError});

  ///获取用户照片墙
  /// URL: '/api/v1/account/user/getImgs'; //我的照片墙
  /// - 参数：无
  /// - Get
  /// - 返回值：AlbumEntity
  /// {
  /// imgUrl : {"maxCount":6,"uid":"104","imgUrl":"http://partynow.oss-cn-hongkong.aliyuncs.com/2024/06/28/fa3fe4be-a552-44e9-ae07-c44d19aa3c3csome_file.jpg?Expires=185544306662491&OSSAccessKeyId=LTAI5tLXLz2tYqHJhxu5pydQ&Signature=ZBp9rIejLgqQyikd62UX%2Biyr6NQ%3D,http://partynow.oss-cn-hongkong.aliyuncs.com/2024/06/28/1a09ea82-4fea-4405-8936-3111c0d9ec82some_file.jpg?Expires=185544306662491&OSSAccessKeyId=LTAI5tLXLz2tYqHJhxu5pydQ&Signature=DGpUar611Z8%2FCBmt%2BnltEoQ3eqo%3D,http://partynow.oss-cn-hongkong.aliyuncs.com/2024/06/28/6c60360d-6894-40c2-9208-71db7f4dc66fsome_file.jpg?Expires=185544306662492&OSSAccessKeyId=LTAI5tLXLz2tYqHJhxu5pydQ&Signature=CopJWzM%2BndioRCkgFEADIjkguas%3D","createdAt":0,"updatedAt":0}
  /// uid : "104"
  /// }
  /// - 调用时机：
  ///     1. 加载用户照片墙时
  void mineAlbumList(
      {NetSuccessCallback<List<ImgUrl>>? onSuccess, NetErrorCallback? onError});

// "/api/v1/guild/zone/cfg/getAll"; //获取国家
  void getCountry(
      {NetSuccessCallback<List<CountryEntity>>? onSuccess,
      NetErrorCallback? onError});

  ///照片墙-新增
  /// URL: '/api/v1/account/user/addImgs'; //照片墙新增
  /// - 参数【params-请求体参数类型】：
  ///     imgUrl: 图片URL，类型String
  /// - 请求方式：POST
  /// - 返回值：bool
  /// - 调用时机：
  ///     1. 用户添加照片到照片墙时
  void mineAlbumAdd(String imgs,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError});

  ///照片墙-删除
  /// URL: '/api/v1/account/user/delImgs'; //照片墙删除
  /// - 参数【queryParameters-请求体参数类型】：
  ///     id: 照片墙id，类型String
  ///     userId: 用户id，类型String
  /// - 请求方式：DELETE
  /// - 返回值：bool
  /// - 调用时机：
  ///     1. 用户从照片墙删除照片时
  void mineAlbumDelete(String id,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError});

  ///照片墙-排序
  /// URL: '/api/v1/account/user/updateImgs'; //照片墙修改排序
  /// - 参数【params-请求体参数类型】：
  ///     imgUrl: 图片URL列表，类型String（按顺序排列的图片URL）
  /// - 请求方式：POST
  /// - 返回值：bool
  /// - 调用时机：
  ///     1. 用户调整照片墙中照片顺序时
  void mineAlbumSort(String imgs,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError});

  ///获取关系列表
  /// URL: '/api/v1/account/concern/getList'; //获取关系列表
  /// - 参数【params-请求体参数类型】：
  ///     type: 类型，类型String（关注/粉丝/好友）
  ///     page: 页码，类型int
  ///     pageSize: 每页数量，默认10，类型int
  ///     keyword: 搜索关键词，类型String（可选）
  /// - 请求方式：POST
  /// - 返回值：RelationListEntity
  /// - 调用时机：
  ///     1. 获取用户关注/粉丝/好友列表时
  void getRelationList(String type, int page,
      {String? keyword,
      NetSuccessCallback<RelationListEntity>? onSuccess,
      NetErrorCallback? onError});

  ///获取好友关注粉丝数量
  /// URL: '/api/v1/account/concern/getCount'; // 关注/好友/粉丝数量
  /// - 参数：无
  /// - 请求方式：GET
  /// - 返回值：Map（包含关注、好友、粉丝、访客数量）
  /// - 调用时机：
  ///     1. 初始化或刷新用户社交数据时
  void mineRelativeCount(
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///我的背包
  /// URL: '/api/v1/props/dress/myDress'; // 我的背包
  /// - 参数【params-请求体参数类型】：
  ///     type: 类型，类型String的int, 1.enter【进场座驾】, 2.userFrame【头像框】, 3.chatFrame【聊天气泡】, 4.wave【声波】, 5.others【其他】, 7.title【称号】
  ///     if (widget.backPackType == BackPackType.enter) {
  /// - 请求方式：POST
  /// - 返回值：List<DressDataEntity>
  /// [
  /// /// id : "473"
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
// ]
  /// - 调用时机：
  ///     1. 加载用户背包装扮物品时
  void mineBackPack(String type,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///装扮（选中/卸下）
  /// URL: '/api/v1/props/dress/update'; // 选中/卸下 装扮
  /// - 参数【params-请求体参数类型】：
  ///     did: 装饰ID，类型num
  ///     status: 状态，类型num（1选中/0卸下）
  /// - 请求方式：POST
  /// - 返回值：bool
  /// - 调用时机：
  ///     1. 用户装备或卸下装饰物品时
  void backPackUpdate(num did, num status,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///金币钻石明细接口
  /// URL: '/api/v1/props/userWall/getMyGoldList'; //金币/钻石充值明细接口
  /// - 参数【params-请求体参数类型】：
  ///     date: 日期，类型String ['yyyy-MM']
  ///     state: 状态，类型String [固定写0]
  ///     type: 类型，类型String 【1=金币，2=钻石，4=充值】
  ///     page: 页码，类型int
  ///     pageSize: 每页数量，默认10，类型int
  /// - 请求方式：GET
  /// - 返回值：MineSpendAllEntity
  /// - 调用时机：
  ///     1. 查询用户金币/钻石交易记录时
  void fkDetail(String date, String state, String type, int page,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///财富等级
  /// URL: '/api/v1/props/dress/getDressConfigLists'; // 财富等级
  /// - 参数：无
  /// - 请求方式：GET
  /// - 返回值：MineLevelDetailEntity
  /// - 调用时机：
  ///     1. 查询用户财富等级配置时
  void levelDetail({NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///贵族等级
  /// URL: '/api/v1/noble/getLists'; // 贵族等级
  /// - 参数：无
  /// - 请求方式：GET
  /// - 返回值：MineNobleDetailEntity
  /// - 调用时机：
  ///     1. 查询用户贵族等级信息时
  void nobleDetail({NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///购买贵族等级
  /// URL: '/api/v1/noble/buyNobleLevel'; // 购买贵族等级
  /// - 参数【FormData】：
  ///     num: 数量，类型String
  ///     noble_level: 贵族等级，类型String
  /// - 请求方式：POST
  /// - 返回值：Dynamic
  /// - 调用时机：
  ///     1. 用户购买或升级贵族等级时
  void buyNoble(String num, String nobleLevel,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///贵族等级配置
  /// URL: '/api/v1/noble/config'; // 贵族等级配置
  /// - 参数：无
  /// - 请求方式：GET
  /// - 返回值：MineNobleConfigEntity
  /// - 调用时机：
  ///     1. 加载贵族等级配置信息时
  void nobleDetailConfig(
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///删除用户
  /// URL: '/api/v1/account/inner/user/delete'; //删除账号
  /// - 参数【queryParameters-路径参数类型】：
  ///     userId: 用户ID，类型String
  /// - 请求方式：GET
  /// - 返回值：bool
  /// - 调用时机：
  ///     1. 用户申请删除账号时
  void deleteAccount(String userId,
      {NetSuccessCallback<bool?>? onSuccess, NetErrorCallback? onError});

  ///更新用户额外信息
  /// URL: '/api/v1/account/ext/updateUserExt'; //更新用户额外信息
  /// - 参数【queryParameters-路径参数类型】：
  ///     key: 键，类型String
  ///     value: 值，类型String
  /// - 请求方式：POST
  /// - 返回值：Dynamic
  /// - 调用时机：
  ///     1. 更新用户扩展属性时
  void extUserUpdate(String key, String value,
      {NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///获取用户额外信息
  /// URL: '/api/v1/account/ext/getAll'; //获取用户额外信息
  /// - 参数【queryParameters-路径参数类型】：
  ///     uid: 用户ID，类型String
  /// - 请求方式：GET
  /// - 返回值：List<ExtUserModel>
  /// - 调用时机：
  ///     1. 获取用户扩展属性时
  void extUserGet(String uid,
      {NetSuccessCallback<List<ExtUserModel>>? onSuccess,
      NetErrorCallback? onError});

  ///能否跟随
  /// URL: '/api/v1/account/ext/checkForbidFollow'; //检测能否关注
  /// - 参数【queryParameters-路径参数类型】：
  ///     uid: 用户ID，类型String
  /// - 请求方式：GET
  /// - 返回值：bool
  /// - 调用时机：
  ///     1. 检查是否可以关注指定用户时
  void checkForbidFollow(String uid,
      {NetSuccessCallback<bool>? onSuccess, NetErrorCallback? onError});

  ///勋章已佩戴的
  /// URL: '/api/v1/account/medal/getWearGroup' 或 '/api/v1/account/title/getWearGroup';
  /// - 参数【queryParameters-路径参数类型】：
  ///     userId: 用户ID，类型String
  ///     limit: 限制数量，类型int
  /// - 请求方式：GET
  /// - 返回值：List<MedalModel>
  /// - 调用时机：
  ///     1. 获取用户当前佩戴的勋章或称号时
  void medalGetWear(String userId, int limit,
      {NetSuccessCallback? onSuccess,
      NetErrorCallback? onError,
      bool title = false});

  ///根据用户获取勋章
  /// URL: '/api/v1/account/medal/getByUserId' 或 '/api/v1/account/title/getByUserId';
  /// - 参数【queryParameters-路径参数类型】：
  ///     userId: 用户ID，类型String
  /// - 请求方式：GET
  /// - 返回值：List<MedalModel>
  /// - 调用时机：
  ///     1. 获取指定用户拥有的所有勋章或称号时
  void medalGetUserId(String userId,
      {NetSuccessCallback? onSuccess,
      NetErrorCallback? onError,
      bool title = false});

  ///获取勋章配置  visitor 0全部 1自己
  /// URL: '/api/v1/account/medal/getAll' 或 '/api/v1/account/title/getAll';
  /// - 参数【queryParameters-路径参数类型】：
  ///     visitor: 访问类型，类型int（0=全部，1=自己）
  /// - 请求方式：GET
  /// - 返回值：MedalConfigModel
  /// - 调用时机：
  ///     1. 获取勋章或称号配置信息时
  void medalGetAll(int visitor,
      {NetSuccessCallback? onSuccess,
      NetErrorCallback? onError,
      bool title = false});

  ///佩戴勋章
  /// URL: '/api/v1/account/medal/wearGroup' 或 '/api/v1/account/title/wearGroup';
  /// - 参数【params-请求体参数类型】：
  ///     list: 勋章ID列表，类型List<int>
  /// - 请求方式：POST
  /// - 返回值：bool
  /// - 调用时机：
  ///     1. 用户选择佩戴某些勋章或称号时
  void medalWear(List<int> list,
      {NetSuccessCallback? onSuccess,
      NetErrorCallback? onError,
      bool title = false});

  ///勋章分类
  /// URL: '/api/v1/account/medal/getTabList';
  /// - 参数：无
  /// - 请求方式：GET
  /// - 返回值：List<MedalCateModel>
  /// - 调用时机：
  ///     1. 获取勋章分类列表时
  void medalGetTab({NetSuccessCallback? onSuccess, NetErrorCallback? onError});

  ///勋章根据分类查列表
  /// URL: '/api/v1/account/medal/getPageList' 或 '/api/v1/account/title/getPageList';
  /// - 参数【queryParameters-路径参数类型】：
  ///     tabId: 分类ID，类型int
  ///     page: 页码，类型int
  ///     visitor: 访问类型，类型int
  ///     pageSize: 每页数量，默认10，类型int
  ///     userState: 用户状态，类型int（可选）
  /// - 请求方式：GET
  /// - 返回值：MedalConfigModel
  /// - 调用时机：
  ///     1. 根据分类获取勋章或称号列表时
  void medalGetTabList(int tabId, int page, int visitor,
      {NetSuccessCallback? onSuccess,
      NetErrorCallback? onError,
      int? userStatus,
      int pageSize = 10,
      bool title = false});
}
