# 用户信息与关系相关接口文档

本文件用于记录用户基本信息、资料卡、用户标签、用户关系、关注/粉丝、黑名单、用户照片墙、用户标签、用户勋章、用户等级、用户贵族等接口。

---

## 是否新用户
- **接口路径**：`GET /api/v1/account/user/getNewUser`、`GET /api/v1/account/user/isNewUser`
- **请求参数**：无
- **响应参数**：
  | 字段名 | 类型 | 说明 |
  |--------|------|------|
  | isNew  | bool | 是否新用户 |

---

## 设置/获取/更新用户信息
- **接口路径**：`POST /api/v1/account/user/setUserInfo`、`POST /api/v1/account/user/updateUserInfo`
- **请求参数**（可选字段，按实际业务）：
  | 字段名   | 类型   | 说明     |
  |----------|--------|----------|
  | nickname | string | 昵称     |
  | desc     | string | 个性签名 |
  | sex      | string | 性别     |
  | birthday | string | 生日     |
  | headImg  | string | 头像     |
  | country  | string | 国家     |
- **响应参数**：
  | 字段名 | 类型 | 说明 |
  |--------|------|------|
  | code   | int  | 状态码 |
  | msg    | string | 提示信息 |

- **接口路径**：`GET /api/v1/account/user/getUserInfo`
- **请求参数**：无
- **响应参数**（UserInfoData）：
  | 字段名   | 类型   | 说明     |
  |----------|--------|----------|
  | userId   | string | 用户ID   |
  | nickname | string | 昵称     |
  | avatar   | string | 头像     |
  | ...      | ...    | 其它用户信息字段 |

---

## 获取资料详情页
- **接口路径**：`POST /api/v1/account/user/getRoomUserDetail`
- **请求参数**：
  | 字段名 | 类型   | 说明   |
  |--------|--------|--------|
  | tuid   | string | 用户ID |
- **响应参数**：OtherInfoEntity（详见 model/common/other_info_entity.dart）

---

## 获取资料页数量
- **接口路径**：`GET /api/v1/account/concern/getUserProfileCount`
- **请求参数**：`uid`（用户ID）
- **响应参数**：
  | 字段名 | 类型 | 说明 |
  |--------|------|------|
  | count  | int  | 数量 |

---

## 获取公会信息
- **接口路径**：`GET /api/v1/guild/info/getGuildInfoByUserId`
- **请求参数**：
  | 字段名 | 类型   | 说明   |
  |--------|--------|--------|
  | uid    | string | 用户ID |
- **响应参数**：UserInfoAgencyInfo（详见 model/common/user_info_agency_info.dart）

---

## 获取座驾/头饰/礼物
- **接口路径**：`GET /api/v1/props/dress/findUserVehicle`、`GET /api/v1/props/dress/findUserHeadwear`
- **请求参数**：
  | 字段名 | 类型   | 说明   |
  |--------|--------|--------|
  | uid    | string | 用户ID |
- **响应参数**：List<UserInfoVehicleEntity>（详见 model/common/user_info_vehicle_entity.dart）

- **接口路径**：`GET /api/v1/props/giftWall/getGiftWallByUserId`
- **请求参数**：
  | 字段名 | 类型   | 说明   |
  |--------|--------|--------|
  | uid    | string | 用户ID |
- **响应参数**：List<UserInfoGiftEntity>（详见 model/common/user_info_gift_entity.dart）

---

## 关注/好友/粉丝数量
- **接口路径**：`GET /api/v1/account/concern/getCount`
- **请求参数**：无
- **响应参数**：
  | 字段名 | 类型 | 说明 |
  |--------|------|------|
  | follow | int  | 关注数 |
  | fans   | int  | 粉丝数 |
  | friend | int  | 好友数 |

---

## 获取关系列表
- **接口路径**：`GET /api/v1/account/concern/getList`
- **请求参数**：无
- **响应参数**：关系列表数组（RelationListEntity，详见 model/common/relation_list_entity.dart）

---

## 关注/取消关注
- **接口路径**：`POST /api/v1/account/concern/update`
- **请求参数**：
  | 字段名 | 类型   | 说明         |
  |--------|--------|--------------|
  | toUid  | string | 目标用户ID   |
  | status | string | 1=关注，0=取消关注 |
- **响应参数**：
  | 字段名 | 类型 | 说明 |
  |--------|------|------|
  | code   | int  | 状态码 |
  | msg    | string | 提示信息 |

---

## 删除账号
- **接口路径**：`GET /api/v1/account/inner/user/delete`
- **请求参数**：
  | 字段名 | 类型   | 说明   |
  |--------|--------|--------|
  | userId | string | 用户ID |
- **响应参数**：
  | 字段名 | 类型 | 说明 |
  |--------|------|------|
  | code   | int  | 状态码 |
  | msg    | string | 提示信息 |

---

## 契约关系相关
- **接口路径**：`GET /api/v1/account/relationship/getMyRelationshipLists`
- **请求参数**：`uid`（可选）
- **响应参数**：ContractListEntity（详见 model/common/contract_list_entity.dart）

- **接口路径**：`POST /api/v1/user/bindRelationship`、`POST /api/v1/user/unBindRelationship`、`POST /api/v1/user/rejectBindRelationship`、`POST /api/v1/user/checkUnlockRelationship`、`POST /api/v1/user/unlockRelationshipSeat`
- **请求参数**：通常包含 userId、targetId、action 等
- **响应参数**：操作结果、关系列表等

---

## 用户标签
- **接口路径**：`POST /api/v1/account/user/getTags`、`POST /api/v1/account/user/getUserTags`
- **请求参数**：无
- **响应参数**：List<TagListEntity>（详见 model/mine/tag_list_entity.dart）

- **接口路径**：`POST /api/v1/account/user/updateUserTag`
- **请求参数**：
  | 字段名 | 类型   | 说明   |
  |--------|--------|--------|
  | tagIds | string | 标签ID，逗号分隔 |
- **响应参数**：
  | 字段名 | 类型 | 说明 |
  |--------|------|------|
  | code   | int  | 状态码 |
  | msg    | string | 提示信息 |

---

## 用户照片墙
- **接口路径**：`POST /api/v1/account/user/getImgs`
- **请求参数**：无
- **响应参数**：AlbumEntity（详见 model/common/album_entity.dart）

- **接口路径**：`POST /api/v1/account/user/addImgs`、`POST /api/v1/account/user/delImgs`、`POST /api/v1/account/user/updateImgs`
- **请求参数**：
  | 字段名 | 类型   | 说明   |
  |--------|--------|--------|
  | imgUrl | string | 图片URL，多个用逗号分隔 |
- **响应参数**：
  | 字段名 | 类型 | 说明 |
  |--------|------|------|
  | code   | int  | 状态码 |
  | msg    | string | 提示信息 |

---

## 勋章相关
- **接口路径**：`GET /api/v1/account/medal/getWearGroup`、`GET /api/v1/account/medal/getByUserId`、`GET /api/v1/account/medal/getAll`、`POST /api/v1/account/medal/wearGroup`、`GET /api/v1/account/medal/getPageList`、`GET /api/v1/account/medal/getTabList`
- **请求参数**：`userId`（用户ID）、`limit`（可选）、`tabId`、`page`、`visitor`、`pageSize`等
- **响应参数**：List<MedalModel>、MedalConfigModel（详见 model/mine/medal_model.dart、model/mine/medal_config_model.dart）

---

## 贵族相关
- **接口路径**：`GET /api/v1/noble/getLists`、`GET /api/v1/noble/config`、`POST /api/v1/noble/buyNobleLevel`
- **请求参数**：
  | 字段名 | 类型   | 说明   |
  |--------|--------|--------|
  | userId | string | 用户ID |
  | level  | int    | 等级   |
- **响应参数**：MineNobleDetailEntity、MineNobleConfigEntity（详见 model/mine/mine_noble_detail_entity.dart、model/mine/mine_noble_config_entity.dart）

--- 