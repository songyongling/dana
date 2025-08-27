package com.dana.live.service;

import com.dana.live.dto.AdminLoginRequestDTO;
import com.dana.live.dto.AdminLoginResponseDTO;
import com.dana.live.dto.UserUpdateRequestDTO;
import com.dana.live.entity.User;

import java.util.List;

/**
 * 管理员服务接口
 * Admin service interface
 */
public interface AdminService {
    
    /**
     * 管理员登录
     * Admin login
     */
    AdminLoginResponseDTO login(AdminLoginRequestDTO loginRequest, String clientIp);
    
    /**
     * 获取所有用户列表（分页）
     * Get all users with pagination
     */
    List<User> getAllUsers(Integer pageNum, Integer pageSize);
    
    /**
     * 根据条件搜索用户
     * Search users by conditions
     */
    List<User> searchUsers(String keyword, Integer status, Integer pageNum, Integer pageSize);
    
    /**
     * 更新用户信息
     * Update user information
     */
    boolean updateUser(UserUpdateRequestDTO updateRequest);
    
    /**
     * 禁用/启用用户
     * Disable/Enable user
     */
    boolean toggleUserStatus(Long userId, Integer status);
    
    /**
     * 获取用户详细信息
     * Get user details
     */
    User getUserDetails(Long userId);
    
    /**
     * 初始化默认管理员账号
     * Initialize default admin account
     */
    void initDefaultAdmin();
} 