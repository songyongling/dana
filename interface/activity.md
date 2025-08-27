# 游戏/活动/爆弹/勋章/CP相关接口文档

本文件用于记录游戏相关、活动相关、爆弹相关、勋章相关、CP相关接口。

---

## CP相关

### 获取CP页面
- **接口路径**：`/api/v1/activity/cp/page`
- **请求方法**：GET
- **请求参数**：
  | 字段名 | 类型   | 必填 | 说明   |
  |--------|--------|------|--------|
  | uid    | string | 是   | 用户ID |
  | type   | int    | 是   | 类型   |
- **响应字段**：
  | 字段名           | 类型   | 说明         |
  |------------------|--------|--------------|
  | id               | string | CP关系ID     |
  | key              | string | 关系key      |
  | sendUid          | string | 发起方用户ID |
  | sendAvatar       | string | 发起方头像   |
  | sendNickname     | string | 发起方昵称   |
  | receiveUid       | string | 接收方用户ID |
  | receiveAvatar    | string | 接收方头像   |
  | receiveNickname  | string | 接收方昵称   |
  | num              | double | 累计值       |
  | createTime       | int    | 创建时间     |
  | updateTime       | int    | 更新时间     |
  | day              | int    | 天数         |
  | lv               | int    | 等级         |
  | nextLv           | int    | 下一级       |
  | nextTotalNum     | double | 下一级所需值 |
  | sendDanaId       | string | 发起方DanaId |
  | receiveDanaId    | string | 接收方DanaId |
  | url              | string | 关系图片     |
- **响应示例**：
```json
[
  {
    "id": "123456",
    "key": "cp_001",
    "sendUid": "1001",
    "sendAvatar": "https://xxx.com/avatar1.png",
    "sendNickname": "Alice",
    "receiveUid": "1002",
    "receiveAvatar": "https://xxx.com/avatar2.png",
    "receiveNickname": "Bob",
    "num": 10,
    "createTime": 1710000000,
    "updateTime": 1710003600,
    "day": 3,
    "lv": 1,
    "nextLv": 2,
    "nextTotalNum": 20,
    "sendDanaId": "dana_1001",
    "receiveDanaId": "dana_1002",
    "url": "https://xxx.com/cp.png"
  }
]
```

### 取消CP
- **接口路径**：`/api/v1/activity/cp/cancel`
- **请求方法**：GET
- **请求参数**：
  | 字段名   | 类型   | 必填 | 说明   |
  |----------|--------|------|--------|
  | otherUid | string | 是   | 对方用户ID |
- **响应字段**：
  | 字段名 | 类型 | 说明     |
  |--------|------|----------|
  | code   | int  | 状态码   |
  | msg    | string | 提示信息 |
- **响应示例**：
```json
{
  "code": 0,
  "msg": "取消成功"
}
```

---

## 爆弹相关

### 获取爆弹奖励
- **接口路径**：`/api/v1/activity/box/getReward`
- **请求方法**：GET
- **请求参数**：
  | 字段名 | 类型   | 必填 | 说明   |
  |--------|--------|------|--------|
  | rid    | string | 是   | 房间ID |
  | lv     | int    | 是   | 等级   |
  | time   | int    | 否   | 时间   |
- **响应字段**：
  | 字段名      | 类型   | 说明         |
  |-------------|--------|--------------|
  | id          | int    | 奖励ID       |
  | groupKey    | string | 分组key      |
  | type        | int    | 奖励类型     |
  | giftId      | int    | 礼物ID       |
  | numOrDay    | int    | 数量/天数    |
  | expand      | string | 扩展字段     |
  | channel     | int    | 渠道         |
  | key         | string | key          |
  | rankKey     | string | 排名key      |
  | name        | string | 奖励名称     |
  | resources   | string | 资源         |
  | sort        | int    | 排序         |
  | uid         | string | 用户ID       |
  | boxType     | int    | 爆弹类型     |
  | worth       | int    | 价值         |
  | displayDimension | string | 展示维度 |
- **响应示例**：
```json
[
  {
    "id": 1,
    "groupKey": "group1",
    "type": 1,
    "giftId": 100,
    "numOrDay": 3,
    "expand": "",
    "channel": 0,
    "key": "key1",
    "rankKey": "rank1",
    "name": "金币",
    "resources": "https://xxx.com/gold.png",
    "sort": 1,
    "uid": "1001",
    "boxType": 0,
    "worth": 100,
    "displayDimension": "coinValue"
  }
]
```

### 获取当前爆弹
- **接口路径**：`/api/v1/activity/box/getNow`
- **请求方法**：GET
- **请求参数**：
  | 字段名 | 类型   | 必填 | 说明   |
  |--------|--------|------|--------|
  | rid    | string | 是   | 房间ID |
- **响应字段**：
  | 字段名      | 类型   | 说明         |
  |-------------|--------|--------------|
  | id          | int    | 爆弹ID       |
  | lv          | int    | 等级         |
  | exp         | double | 经验         |
  | name        | string | 爆弹名称     |
  | openUrl     | string | 打开图片     |
  | closeUrl    | string | 关闭图片     |
  | smallOpenUrl| string | 小图打开     |
  | smallCloseUrl| string| 小图关闭     |
  | sort        | int    | 排序         |
  | createTime  | int    | 创建时间     |
  | updateTime  | int    | 更新时间     |
  | opUid       | string | 操作用户ID   |
  | rewardList  | array  | 奖励列表     |
  | totalExp    | double | 总经验       |
  | time        | int    | 时间         |
  | nowLv       | int    | 当前等级     |
  | nowExp      | double | 当前经验     |
  | nextLv      | int    | 下一级       |
  | avatar      | string | 爆弹头像     |
  | rank        | array  | 排行榜       |
- **响应示例**：
```json
{
  "id": 1,
  "lv": 2,
  "exp": 150.5,
  "name": "房间爆弹",
  "openUrl": "https://xxx.com/open.png",
  "closeUrl": "https://xxx.com/close.png",
  "smallOpenUrl": "https://xxx.com/small_open.png",
  "smallCloseUrl": "https://xxx.com/small_close.png",
  "sort": 1,
  "createTime": 1710000000,
  "updateTime": 1710003600,
  "opUid": "1001",
  "rewardList": [
    {
      "id": 1,
      "name": "金币",
      "type": 1,
      "worth": 100
    }
  ],
  "totalExp": 300.5,
  "time": 1710000000,
  "nowLv": 2,
  "nowExp": 150.5,
  "nextLv": 3,
  "avatar": "https://xxx.com/avatar.png",
  "rank": [
    {
      "uid": "1001",
      "nickname": "Alice",
      "score": 1000
    }
  ]
}
```

### 获取爆弹详情
- **接口路径**：`/api/v1/activity/box/getDetail`
- **请求方法**：GET
- **请求参数**：
  | 字段名 | 类型   | 必填 | 说明   |
  |--------|--------|------|--------|
  | rid    | string | 是   | 房间ID |
  | lv     | int    | 是   | 等级   |
  | time   | int    | 否   | 时间   |
- **响应**：ActivityBoxModel

### 获取爆弹历史
- **接口路径**：`/api/v1/activity/box/getLastOpen`
- **请求方法**：GET
- **请求参数**：
  | 字段名 | 类型   | 必填 | 说明   |
  |--------|--------|------|--------|
  | rid    | string | 是   | 房间ID |
- **响应**：List<ActivityBoxModel>

### 获取爆弹配置
- **接口路径**：`/api/v1/activity/box/getConfig`
- **请求方法**：GET
- **请求参数**：无
- **响应**：List<ActivityBoxModel>

---

## 勋章相关

### 获取佩戴勋章
- **接口路径**：`/api/v1/account/medal/getWearGroup`
- **请求方法**：GET
- **请求参数**：
  | 字段名 | 类型   | 必填 | 说明   |
  |--------|--------|------|--------|
  | userId | string | 是   | 用户ID |
  | limit  | int    | 否   | 数量   |
- **响应**：List<MedalModel>

### 获取用户勋章
- **接口路径**：`/api/v1/account/medal/getByUserId`
- **请求方法**：GET
- **请求参数**：
  | 字段名 | 类型   | 必填 | 说明   |
  |--------|--------|------|--------|
  | userId | string | 是   | 用户ID |
- **响应**：List<MedalModel>

### 获取全部勋章
- **接口路径**：`/api/v1/account/medal/getAll`
- **请求方法**：GET
- **请求参数**：
  | 字段名  | 类型   | 必填 | 说明   |
  |---------|--------|------|--------|
  | visitor | int    | 是   | 访客标识|
- **响应**：MedalConfigModel

### 佩戴勋章
- **接口路径**：`/api/v1/account/medal/wearGroup`
- **请求方法**：POST
- **请求参数**：
  | 字段名 | 类型     | 必填 | 说明   |
  |--------|----------|------|--------|
  | list   | int[]    | 是   | 勋章ID数组 |
- **响应**：操作结果（布尔/状态码）

### 获取勋章Tab
- **接口路径**：`/api/v1/account/medal/getTabList`
- **请求方法**：GET
- **请求参数**：无
- **响应**：List<MedalCateModel>

### 获取勋章Tab下列表
- **接口路径**：`/api/v1/account/medal/getPageList`
- **请求方法**：GET
- **请求参数**：
  | 字段名 | 类型   | 必填 | 说明   |
  |--------|--------|------|--------|
  | userId | string | 是   | 用户ID |
- **响应字段**：
  | 字段名      | 类型   | 说明         |
  |-------------|--------|--------------|
  | medalId     | int    | 勋章ID       |
  | name        | string | 勋章名称     |
  | pic         | string | 勋章图片     |
  | description | string | 勋章描述     |
  | state       | int    | 状态         |
  | groupId     | int    | 分组ID       |
  | groupName   | string | 分组名称     |
  | userState   | int    | 用户拥有状态 |
- **响应示例**：
```json
[
  {
    "medalId": 101,
    "name": "活跃达人",
    "pic": "https://xxx.com/medal.png",
    "description": "连续活跃7天",
    "state": 1,
    "groupId": 1,
    "groupName": "活跃",
    "userState": 1
  }
]
```

---

## 游戏相关

### 获取游戏列表
- **接口路径**：`/api/v1/party/tp/verify/getGameList`
- **请求方法**：GET
- **请求参数**：无
- **响应字段**：
  | 字段名      | 类型   | 说明         |
  |-------------|--------|--------------|
  | id          | int    | 游戏ID       |
  | gameId      | string | 游戏唯一ID   |
  | gamePlatform| string | 游戏平台     |
  | gameName    | string | 游戏名称     |
  | gameIcon    | string | 游戏图标     |
  | gameLink    | string | 游戏链接     |
  | scale       | string | 比例         |
  | seq         | int    | 序号         |
- **响应示例**：
```json
[
  {
    "id": 1,
    "gameId": "game_001",
    "gamePlatform": "web",
    "gameName": "消消乐",
    "gameIcon": "https://xxx.com/game_icon.png",
    "gameLink": "https://xxx.com/game",
    "scale": "16:9",
    "seq": 1
  }
]
```

### 获取游戏Token
- **接口路径**：`