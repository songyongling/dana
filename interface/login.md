# 登录相关接口文档

---

## 1. 发送短信验证码

- **接口路径**：`POST /api/v1/account/session/sms/captcha/send`

### 请求参数
| 字段名    | 类型   | 是否必填 | 说明           |
|-----------|--------|----------|----------------|
| phone     | string | 是       | 手机号         |
| areaCode  | string | 是       | 区号（如 "86"）|
| type      | int    | 是       | 发送类型（如 1=注册，2=登录，3=找回密码等）|
| captcha   | string | 否       | 图形验证码（如有防刷需求时）|

#### 请求示例
```json
{
  "phone": "13800138000",
  "areaCode": "86",
  "type": 2,
  "captcha": "abcd"
}
```

### 返回参数
| 字段名 | 类型   | 说明         |
|--------|--------|--------------|
| code   | int    | 状态码，0 表示成功 |
| msg    | string | 提示信息     |
| data   | object | 额外数据（通常为空或不返回）|

#### 返回示例（成功）
```json
{
  "code": 0,
  "msg": "发送成功"
}
```

#### 返回示例（失败）
```json
{
  "code": 1001,
  "msg": "手机号格式不正确"
}
```

---

## 2. 密码登录

- **接口路径**：`POST /api/v1/account/session/pwd/captcha/login`

### 请求参数
| 字段名   | 类型   | 是否必填 | 说明     |
|----------|--------|----------|----------|
| phone    | string | 是       | 手机号   |
| areaCode | string | 是       | 区号     |
| password | string | 是       | 密码     |
| captcha  | string | 否       | 验证码（如有）|

#### 请求示例
```json
{
  "phone": "13800138000",
  "areaCode": "86",
  "password": "123456",
  "captcha": "abcd"
}
```

### 返回参数
| 字段名              | 类型   | 说明           |
|---------------------|--------|----------------|
| loginToken          | string | 登录token      |
| changePasswordToken | string | 修改密码token（可选）|
| code                | int    | 状态码         |
| msg                 | string | 提示信息       |

#### 返回示例
```json
{
  "code": 0,
  "msg": "登录成功",
  "loginToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "changePasswordToken": null
}
```

---

## 3. 验证码登录

- **接口路径**：`POST /api/v1/account/session/sms/captcha/login`

### 请求参数
| 字段名   | 类型   | 是否必填 | 说明     |
|----------|--------|----------|----------|
| phone    | string | 是       | 手机号   |
| areaCode | string | 是       | 区号     |
| captcha  | string | 是       | 验证码   |

#### 请求示例
```json
{
  "phone": "13800138000",
  "areaCode": "86",
  "captcha": "123456"
}
```

### 返回参数
| 字段名              | 类型   | 说明           |
|---------------------|--------|----------------|
| loginToken          | string | 登录token      |
| changePasswordToken | string | 修改密码token（可选）|
| code                | int    | 状态码         |
| msg                 | string | 提示信息       |

#### 返回示例
```json
{
  "code": 0,
  "msg": "登录成功",
  "loginToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "changePasswordToken": null
}
```

---

## 4. 密码设置（首次设置/重置）

- **接口路径**：`POST /api/v1/account/session/pwd/update/login`

### 请求参数
| 字段名   | 类型   | 是否必填 | 说明     |
|----------|--------|----------|----------|
| phone    | string | 是       | 手机号   |
| areaCode | string | 是       | 区号     |
| password | string | 是       | 新密码   |
| captcha  | string | 是       | 验证码   |

#### 请求示例
```json
{
  "phone": "13800138000",
  "areaCode": "86",
  "password": "newpassword",
  "captcha": "123456"
}
```

### 返回参数
| 字段名 | 类型   | 说明         |
|--------|--------|--------------|
| code   | int    | 状态码       |
| msg    | string | 提示信息     |

#### 返回示例
```json
{
  "code": 0,
  "msg": "密码设置成功"
}
```

---

## 5. 忘记密码

- **接口路径**：`POST /api/v1/account/session/pwd/update`

### 请求参数
| 字段名   | 类型   | 是否必填 | 说明     |
|----------|--------|----------|----------|
| phone    | string | 是       | 手机号   |
| areaCode | string | 是       | 区号     |
| password | string | 是       | 新密码   |
| captcha  | string | 是       | 验证码   |

#### 请求示例
```json
{
  "phone": "13800138000",
  "areaCode": "86",
  "password": "newpassword",
  "captcha": "123456"
}
```

### 返回参数
| 字段名 | 类型   | 说明         |
|--------|--------|--------------|
| code   | int    | 状态码       |
| msg    | string | 提示信息     |

#### 返回示例
```json
{
  "code": 0,
  "msg": "密码重置成功"
}
```

---

## 6. 发送邮箱验证码

- **接口路径**：`POST /api/v1/account/session/captcha/emailapp/send`

### 请求参数
| 字段名 | 类型   | 是否必填 | 说明   |
|--------|--------|----------|--------|
| username  | string | 是       | 邮箱   |
| type   | int    | 是       | 类型   |

#### 请求示例
```json
{
  "username": "test@example.com",
  "type": 2
}
```

### 返回参数
| 字段名 | 类型   | 说明         |
|--------|--------|--------------|
| code   | int    | 状态码       |
| msg    | string | 提示信息     |

#### 返回示例
```json
{
  "code": 0,
  "msg": "发送成功"
}
```

---

## 7. 邮箱登录

- **接口路径**：`POST /api/v1/account/session/captcha/emailapp/login`

### 请求参数
| 字段名 | 类型   | 是否必填 | 说明   |
|--------|--------|----------|--------|
| email  | string | 是       | 邮箱   |
| captcha| string | 是       | 验证码 |

#### 请求示例
```json
{
  "email": "test@example.com",
  "captcha": "123456"
}
```

### 返回参数
| 字段名              | 类型   | 说明           |
|---------------------|--------|----------------|
| loginToken          | string | 登录token      |
| changePasswordToken | string | 修改密码token（可选）|
| code                | int    | 状态码         |
| msg                 | string | 提示信息       |

#### 返回示例
```json
{
  "code": 0,
  "msg": "登录成功",
  "loginToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "changePasswordToken": null
}
```

---

## 8. Google 登录

### 8.1 获取 Google 登录 state
- **接口路径**：`GET /api/v1/account/session/oauth/googleapp/request`

#### 返回参数
| 字段名 | 类型   | 说明         |
|--------|--------|--------------|
| code   | int    | 状态码       |
| msg    | string | 提示信息     |
| state  | string | state参数    |
| url    | string | 跳转授权url  |

#### 返回示例
```json
{
  "code": 0,
  "msg": "success",
  "state": "xxxx",
  "url": "https://accounts.google.com/o/oauth2/auth?..."
}
```

### 8.2 Google 登录
- **接口路径**：`POST /api/v1/account/session/oauth/googleapp/login`

#### 请求参数
| 字段名 | 类型   | 是否必填 | 说明   |
|--------|--------|----------|--------|
| code   | string | 是       | 授权码 |
| state  | string | 是       | state  |

#### 请求示例
```json
{
  "code": "xxxx",
  "state": "xxxx"
}
```

#### 返回参数
| 字段名              | 类型   | 说明           |
|---------------------|--------|----------------|
| loginToken          | string | 登录token      |
| changePasswordToken | string | 修改密码token（可选）|
| code                | int    | 状态码         |
| msg                 | string | 提示信息       |

#### 返回示例
```json
{
  "code": 0,
  "msg": "登录成功",
  "loginToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "changePasswordToken": null
}
```

---

## 9. Apple 登录

### 9.1 获取 Apple 登录 state
- **接口路径**：`GET /api/v1/account/session/oauth/appleapp/request`

#### 返回参数
| 字段名 | 类型   | 说明         |
|--------|--------|--------------|
| code   | int    | 状态码       |
| msg    | string | 提示信息     |
| state  | string | state参数    |
| url    | string | 跳转授权url  |

#### 返回示例
```json
{
  "code": 0,
  "msg": "success",
  "state": "xxxx",
  "url": "https://appleid.apple.com/auth/authorize?..."
}
```

### 9.2 Apple 登录
- **接口路径**：`POST /api/v1/account/session/oauth/appleapp/login`

#### 请求参数
| 字段名 | 类型   | 是否必填 | 说明   |
|--------|--------|----------|--------|
| code   | string | 是       | 授权码 |
| state  | string | 是       | state  |

#### 请求示例
```json
{
  "code": "xxxx",
  "state": "xxxx"
}
```

#### 返回参数
| 字段名              | 类型   | 说明           |
|---------------------|--------|----------------|
| loginToken          | string | 登录token      |
| changePasswordToken | string | 修改密码token（可选）|
| code                | int    | 状态码         |
| msg                 | string | 提示信息       |

#### 返回示例
```json
{
  "code": 0,
  "msg": "登录成功",
  "loginToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "changePasswordToken": null
}
```

---

## 10. SnapChat 登录

### 10.1 获取 SnapChat 登录 state
- **接口路径**：`GET /api/v1/account/session/oauth/snapchat/request`

#### 返回参数
| 字段名 | 类型   | 说明         |
|--------|--------|--------------|
| code   | int    | 状态码       |
| msg    | string | 提示信息     |
| state  | string | state参数    |
| url    | string | 跳转授权url  |

#### 返回示例
```json
{
  "code": 0,
  "msg": "success",
  "state": "xxxx",
  "url": "https://accounts.snapchat.com/accounts/oauth2/auth?..."
}
```

### 10.2 SnapChat 登录
- **接口路径**：`POST /api/v1/account/session/oauth/snapchat/login`

#### 请求参数
| 字段名 | 类型   | 是否必填 | 说明   |
|--------|--------|----------|--------|
| code   | string | 是       | 授权码 |
| state  | string | 是       | state  |

#### 请求示例
```json
{
  "code": "xxxx",
  "state": "xxxx"
}
```

#### 返回参数
| 字段名              | 类型   | 说明           |
|---------------------|--------|----------------|
| loginToken          | string | 登录token      |
| changePasswordToken | string | 修改密码token（可选）|
| code                | int    | 状态码         |
| msg                 | string | 提示信息       |

#### 返回示例
```json
{
  "code": 0,
  "msg": "登录成功",
  "loginToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "changePasswordToken": null
}
```

---

## 11. 退出登录

- **接口路径**：`POST /api/v1/account/session/logout`

### 请求参数
无

#### 请求示例
```json
{}
```

### 返回参数
| 字段名 | 类型   | 说明         |
|--------|--------|--------------|
| code   | int    | 状态码       |
| msg    | string | 提示信息     |

#### 返回示例
```json
{
  "code": 0,
  "msg": "退出成功"
}
```

---

## 12. 撤销注销

- **接口路径**：`POST /api/v1/account/user/revokeCancel`

### 请求参数
无

#### 请求示例
```json
{}
```

### 返回参数
| 字段名 | 类型   | 说明         |
|--------|--------|--------------|
| code   | int    | 状态码       |
| msg    | string | 提示信息     |

#### 返回示例
```json
{
  "code": 0,
  "msg": "撤销注销成功"
}
```

---

## 13. 是否新用户

- **接口路径**：`GET /api/v1/account/user/getNewUser` 或 `GET /api/v1/account/user/isNewUser`

### 请求参数
无

#### 请求示例
```
无
```

### 返回参数
| 字段名   | 类型   | 说明         |
|----------|--------|--------------|
| status   | int    | 0/1 是否新用户|
| nicknames| array  | 推荐昵称     |
| headimgs | array  | 推荐头像     |
| code     | int    | 状态码       |
| msg      | string | 提示信息     |

#### 返回示例
```json
{
  "code": 0,
  "msg": "success",
  "status": 1,
  "nicknames": ["小明", "小红"],
  "headimgs": ["https://xxx.com/1.png", "https://xxx.com/2.png"]
}
```

---

## 14. 设置用户信息

- **接口路径**：`POST /api/v1/account/user/setUserInfo`

### 请求参数
| 字段名   | 类型   | 是否必填 | 说明     |
|----------|--------|----------|----------|
| nickname | string | 是       | 昵称     |
| avatar   | string | 是       | 头像     |
| sex      | int    | 是       | 性别     |
| ...      | ...    | ...      | 其他用户信息|

#### 请求示例
```json
{
  "nickname": "小明",
  "avatar": "https://xxx.com/1.png",
  "sex": 1
}
```

### 返回参数
| 字段名 | 类型   | 说明         |
|--------|--------|--------------|
| code   | int    | 状态码       |
| msg    | string | 提示信息     |
| ...    | ...    | 用户信息字段 |

#### 返回示例
```json
{
  "code": 0,
  "msg": "设置成功",
  "uid": "10001",
  "nickname": "小明",
  "avatar": "https://xxx.com/1.png",
  "sex": 1
}
```

---

## 15. 获取用户信息

- **接口路径**：`GET /api/v1/account/user/getUserInfo`

### 请求参数
无

#### 请求示例
```
无
```

### 返回参数
| 字段名 | 类型   | 说明         |
|--------|--------|--------------|
| code   | int    | 状态码       |
| msg    | string | 提示信息     |
| ...    | ...    | 用户信息字段 |

#### 返回示例
```json
{
  "code": 0,
  "msg": "success",
  "uid": "10001",
  "nickname": "小明",
  "avatar": "https://xxx.com/1.png",
  "sex": 1
}
```

---

## 16. 更新用户数据

- **接口路径**：`POST /api/v1/account/user/updateUserInfo`

### 请求参数
| 字段名   | 类型   | 是否必填 | 说明     |
|----------|--------|----------|----------|
| nickname | string | 否       | 昵称     |
| avatar   | string | 否       | 头像     |
| sex      | int    | 否       | 性别     |
| ...      | ...    | ...      | 其他用户信息|

#### 请求示例
```json
{
  "nickname": "小明",
  "avatar": "https://xxx.com/1.png"
}
```

### 返回参数
| 字段名 | 类型   | 说明         |
|--------|--------|--------------|
| code   | int    | 状态码       |
| msg    | string | 提示信息     |
| ...    | ...    | 用户信息字段 |

#### 返回示例
```json
{
  "code": 0,
  "msg": "更新成功",
  "uid": "10001",
  "nickname": "小明",
  "avatar": "https://xxx.com/1.png",
  "sex": 1
}
```
