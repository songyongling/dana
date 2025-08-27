package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 管理员表
 * Admin table for system administration
 */
@Data
@TableName("admin")
public class Admin {
    /** 管理员ID / Admin ID */
    @TableId("id")
    private Long id;
    
    /** 管理员用户名（唯一） / Admin username (unique) */
    @TableField("username")
    private String username;
    
    /** 密码（加密存储） / Password (encrypted) */
    @TableField("password")
    private String password;
    
    /** 邮箱 / Email */
    @TableField("email")
    private String email;
    
    /** 真实姓名 / Real name */
    @TableField("real_name")
    private String realName;
    
    /** 角色：SUPER_ADMIN-超级管理员，ADMIN-普通管理员 / Role: SUPER_ADMIN, ADMIN */
    @TableField("role")
    private String role;
    
    /** 状态：1-正常，0-禁用 / Status: 1-active, 0-disabled */
    @TableField("status")
    private Integer status;
    
    /** 最后登录时间 / Last login time */
    @TableField("last_login_time")
    private Date lastLoginTime;
    
    /** 最后登录IP / Last login IP */
    @TableField("last_login_ip")
    private String lastLoginIp;
    
    /** 创建时间 / Create time */
    @TableField("create_time")
    private Date createTime;
    
    /** 更新时间 / Update time */
    @TableField("update_time")
    private Date updateTime;
    
    /** 创建者ID / Creator ID */
    @TableField("creator_id")
    private Long creatorId;
} 