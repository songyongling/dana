package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 用户表
 * 对应表：user
 */
@Data
@TableName("user")
public class User {
    /** 用户ID */
    @TableId("id")
    private Long id;
    /** 用户名（唯一） */
    @TableField("username")
    private String username;
    /** 密码（加密存储，短信/Google登录用户可为空） */
    @TableField("password")
    private String password;
    /** 简介 */
    @TableField("`desc`")
    private String desc;
    /** 邮箱（可为空，唯一） */
    @TableField("email")
    private String email;
    /** 手机号（可为空，唯一，用于短信登录） */
    @TableField("phone")
    private String phone;
    /** Google账号ID（可为空，唯一，用于Google登录） */
    @TableField("google_id")
    private String googleId;
    /** 用户头像URL */
    @TableField("avatar")
    private String avatar;
    /** 性别：0-未知，1-男，2-女 */
    @TableField("sex")
    private Integer sex;
    private Date birthday;
    @TableField("is_new_user")
    private Integer isNewUser;
    /** 状态：1-正常，0-禁用 */
    @TableField("status")
    private Integer status;
    /** 是否为私密账号：1-是，0-否 */
    @TableField("is_private")
    private Integer isPrivate;
    /** 关注数 */
    @TableField("follow_count")
    private Integer followCount;
    /** 粉丝数 */
    @TableField("follower_count")
    private Integer followerCount;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
    /** 第一次登陆时间 */
    @TableField("first_login_time")
    private Date firstLoginTime;
    /** 申请时间 */
    @TableField("apply_time")
    private Date applyTime;
    /** 注销申请时间 */
    @TableField("cancel_apply_time")
    private Date cancelApplyTime;
}