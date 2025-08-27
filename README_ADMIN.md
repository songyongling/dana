# Dana Live 管理员模块 / Admin Module

## 概述 / Overview

管理员模块为 Dana Live 应用提供后台管理功能，包括用户管理、系统监控等功能。

The admin module provides backend management functionality for the Dana Live application, including user management, system monitoring, and more.

## 功能特性 / Features

### ✅ 已实现功能 / Implemented Features
- **管理员登录** / Admin Login
- **获取所有用户列表** / Get All Users List  
- **搜索用户** / Search Users
- **更新用户信息** / Update User Info
- **禁用/启用用户** / Disable/Enable Users
- **获取用户详细信息** / Get User Details
- **默认管理员账号自动创建** / Auto Default Admin Account Creation

## 默认账号 / Default Account

| 字段 / Field | 值 / Value |
|-------------|-----------|
| 用户名 / Username | `admin` |
| 密码 / Password | `admin123` |
| 角色 / Role | `SUPER_ADMIN` |

## API 接口文档 / API Documentation

### 基础信息 / Base Information
- **Base URL**: `/api/v1/admin`
- **Content-Type**: `application/json`
- **认证方式 / Authentication**: JWT Token (除登录接口外 / Except login endpoint)

### 1. 管理员登录 / Admin Login

**Endpoint**: `POST /api/v1/admin/login`

**请求体 / Request Body**:
```json
{
  "username": "admin",
  "password": "admin123"
}
```

**响应 / Response**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": {
    "token": "eyJhbGciOiJIUzUxMiJ9...",
    "adminId": "1",
    "username": "admin",
    "email": "admin@dana.live",
    "realName": "系统管理员",
    "role": "SUPER_ADMIN"
  }
}
```

### 2. 获取所有用户列表 / Get All Users

**Endpoint**: `GET /api/v1/admin/users`

**请求参数 / Query Parameters**:
- `pageNum`: 页码 / Page number (默认: 1)
- `pageSize`: 页面大小 / Page size (默认: 20)

**Header**: 
```
Authorization: Bearer {token}
```

**响应 / Response**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": {
    "users": [
      {
        "id": 1,
        "username": "user123",
        "email": "user@example.com",
        "phone": "1234567890",
        "status": 1,
        "createTime": "2024-01-01T10:00:00",
        ...
      }
    ],
    "pageNum": 1,
    "pageSize": 20,
    "total": 5
  }
}
```

### 3. 搜索用户 / Search Users

**Endpoint**: `GET /api/v1/admin/users/search`

**请求参数 / Query Parameters**:
- `keyword`: 搜索关键词 / Search keyword (可选 / Optional)
- `status`: 用户状态 / User status (可选: 0-禁用, 1-正常)
- `pageNum`: 页码 / Page number (默认: 1)
- `pageSize`: 页面大小 / Page size (默认: 20)

**Header**: 
```
Authorization: Bearer {token}
```

### 4. 更新用户信息 / Update User Info

**Endpoint**: `POST /api/v1/admin/users/update`

**Header**: 
```
Authorization: Bearer {token}
```

**请求体 / Request Body**:
```json
{
  "userId": 123,
  "username": "newUsername",
  "email": "new@example.com",
  "phone": "1234567890",
  "status": 1,
  "sex": 1,
  "desc": "New description",
  "isPrivate": 0
}
```

**响应 / Response**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": true
}
```

### 5. 禁用/启用用户 / Toggle User Status

**Endpoint**: `POST /api/v1/admin/users/{userId}/status`

**路径参数 / Path Parameters**:
- `userId`: 用户ID / User ID

**请求参数 / Query Parameters**:
- `status`: 状态 / Status (0-禁用 / Disable, 1-启用 / Enable)

**Header**: 
```
Authorization: Bearer {token}
```

### 6. 获取用户详细信息 / Get User Details

**Endpoint**: `GET /api/v1/admin/users/{userId}`

**路径参数 / Path Parameters**:
- `userId`: 用户ID / User ID

**Header**: 
```
Authorization: Bearer {token}
```

### 7. 管理员信息 / Admin Info

**Endpoint**: `GET /api/v1/admin/info`

**响应 / Response**:
```json
{
  "code": 200,
  "message": "操作成功", 
  "data": {
    "message": "管理员模块已初始化",
    "defaultUsername": "admin",
    "defaultPassword": "admin123"
  }
}
```

## 数据库表结构 / Database Schema

### admin 表 / Admin Table

| 字段 / Field | 类型 / Type | 说明 / Description |
|-------------|------------|-------------------|
| id | bigint(20) | 管理员ID / Admin ID |
| username | varchar(50) | 用户名 / Username |
| password | varchar(100) | 密码（加密） / Password (encrypted) |
| email | varchar(100) | 邮箱 / Email |
| real_name | varchar(100) | 真实姓名 / Real name |
| role | varchar(20) | 角色 / Role |
| status | tinyint(4) | 状态 / Status |
| last_login_time | datetime | 最后登录时间 / Last login time |
| last_login_ip | varchar(50) | 最后登录IP / Last login IP |
| create_time | datetime | 创建时间 / Create time |
| update_time | datetime | 更新时间 / Update time |
| creator_id | bigint(20) | 创建者ID / Creator ID |

## 部署说明 / Deployment Instructions

### 1. 数据库初始化 / Database Initialization

执行以下 SQL 脚本创建管理员表：

Execute the following SQL script to create the admin table:

```sql
-- 在数据库中执行 / Execute in database
source src/main/resources/db/admin_init.sql;
```

### 2. 应用启动 / Application Startup

应用启动时会自动：

The application will automatically:

1. 创建默认管理员账号 / Create default admin account
2. 初始化管理员模块 / Initialize admin module
3. 设置安全配置 / Configure security settings

### 3. 验证部署 / Verify Deployment

访问管理员信息接口验证部署：

Visit the admin info endpoint to verify deployment:

```bash
curl -X GET http://localhost:8080/api/v1/admin/info
```

## 安全说明 / Security Notes

1. **密码加密** / Password Encryption: 使用 BCrypt 加密算法
2. **JWT 认证** / JWT Authentication: 所有管理员操作需要有效的 JWT 令牌
3. **权限控制** / Permission Control: 基于角色的访问控制 (RBAC)
4. **登录日志** / Login Logs: 记录登录时间和IP地址

## 错误码 / Error Codes

| 错误码 / Code | 说明 / Description |
|-------------|------------------|
| 200 | 操作成功 / Success |
| 400 | 参数错误 / Parameter error |
| 401 | 未认证 / Unauthorized |
| 403 | 无权限 / Forbidden |
| 404 | 资源不存在 / Resource not found |
| 500 | 服务器内部错误 / Internal server error |

## 联系支持 / Support

如有问题，请联系开发团队。

For any issues, please contact the development team. 