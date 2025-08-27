package com.dana.live.dto;

import lombok.Data;
import lombok.AllArgsConstructor;
import lombok.NoArgsConstructor;

/**
 * 管理员登录响应DTO
 * Admin login response DTO
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
public class AdminLoginResponseDTO {
    
    /** JWT令牌 / JWT token */
    private String token;
    
    /** 管理员ID / Admin ID */
    private String adminId;
    
    /** 用户名 / Username */
    private String username;
    
    /** 邮箱 / Email */
    private String email;
    
    /** 真实姓名 / Real name */
    private String realName;
    
    /** 角色 / Role */
    private String role;
} 