package com.dana.live.dto;

import lombok.Data;

/**
 * 用户信息更新请求DTO (管理员操作)
 * User update request DTO (admin operation)
 */
@Data
public class UserUpdateRequestDTO {
    
    /** 用户ID / User ID */
    private Long userId;
    
    /** 用户名 / Username */
    private String username;
    
    /** 邮箱 / Email */
    private String email;
    
    /** 手机号 / Phone */
    private String phone;
    
    /** 状态：1-正常，0-禁用 / Status: 1-active, 0-disabled */
    private Integer status;
    
    /** 性别：0-未知，1-男，2-女 / Gender: 0-unknown, 1-male, 2-female */
    private Integer sex;
    
    /** 用户简介 / User description */
    private String desc;
    
    /** 是否为私密账号：1-是，0-否 / Is private: 1-yes, 0-no */
    private Integer isPrivate;
} 