package com.dana.live.dto;

import lombok.Data;

import javax.validation.constraints.NotBlank;

/**
 * 管理员登录请求DTO
 * Admin login request DTO
 */
@Data
public class AdminLoginRequestDTO {
    
    /** 用户名 / Username */
    @NotBlank(message = "用户名不能为空 / Username cannot be empty")
    private String username;
    
    /** 密码 / Password */
    @NotBlank(message = "密码不能为空 / Password cannot be empty")
    private String password;
} 