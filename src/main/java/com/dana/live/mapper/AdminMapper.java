package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.Admin;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.util.Date;
import java.util.Optional;

/**
 * 管理员数据访问层
 * Admin data access layer
 */
@Mapper
public interface AdminMapper extends BaseMapper<Admin> {
    
    /**
     * 根据用户名查找管理员
     * Find admin by username
     */
    @Select("SELECT * FROM admin WHERE username = #{username} LIMIT 1")
    Optional<Admin> findByUsername(@Param("username") String username);
    
    /**
     * 根据邮箱查找管理员
     * Find admin by email
     */
    @Select("SELECT * FROM admin WHERE email = #{email} LIMIT 1")
    Optional<Admin> findByEmail(@Param("email") String email);
    
    /**
     * 更新最后登录信息
     * Update last login info
     */
    @Update("UPDATE admin SET last_login_time = #{loginTime}, last_login_ip = #{loginIp} WHERE id = #{adminId}")
    int updateLastLoginInfo(@Param("adminId") Long adminId, @Param("loginTime") Date loginTime, @Param("loginIp") String loginIp);
    
    /**
     * 检查用户名是否存在
     * Check if username exists
     */
    @Select("SELECT COUNT(1) FROM admin WHERE username = #{username}")
    int existsByUsername(@Param("username") String username);
    
    /**
     * 检查邮箱是否存在
     * Check if email exists
     */
    @Select("SELECT COUNT(1) FROM admin WHERE email = #{email}")
    int existsByEmail(@Param("email") String email);
} 