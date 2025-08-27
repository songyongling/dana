package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.dana.live.dto.AdminLoginRequestDTO;
import com.dana.live.dto.AdminLoginResponseDTO;
import com.dana.live.dto.UserUpdateRequestDTO;
import com.dana.live.entity.Admin;
import com.dana.live.entity.User;
import com.dana.live.mapper.AdminMapper;
import com.dana.live.mapper.UserMapper;
import com.dana.live.security.jwt.JwtAdminUtils;
import com.dana.live.service.AdminService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.Date;
import java.util.List;
import java.util.Optional;

/**
 * Admin service implementation
 */
@Slf4j
@Service
public class AdminServiceImpl implements AdminService {
    
    @Autowired
    private AdminMapper adminMapper;
    
    @Autowired
    private UserMapper userMapper;
    
    @Autowired
    private PasswordEncoder passwordEncoder;
    
    @Autowired
    private JwtAdminUtils jwtAdminUtils;
    
    @Override
    public AdminLoginResponseDTO login(AdminLoginRequestDTO loginRequest, String clientIp) {
        // Find admin by username
        Optional<Admin> adminOpt = adminMapper.findByUsername(loginRequest.getUsername());
        if (!adminOpt.isPresent()) {
            throw new RuntimeException("Admin not found");
        }
        
        Admin admin = adminOpt.get();
        
        // Check admin status
        if (admin.getStatus() == 0) {
            throw new RuntimeException("Admin account is disabled");
        }
        
        // Verify password
        if (!passwordEncoder.matches(loginRequest.getPassword(), admin.getPassword())) {
            throw new RuntimeException("Invalid password");
        }
        
        // Update last login info
        adminMapper.updateLastLoginInfo(admin.getId(), new Date(), clientIp);
        
        // Generate admin-specific JWT token
        String jwt = jwtAdminUtils.generateAdminJwtToken(admin.getId(), admin.getUsername(), admin.getRole());
        
        return new AdminLoginResponseDTO(
                jwt,
                String.valueOf(admin.getId()),
                admin.getUsername(),
                admin.getEmail(),
                admin.getRealName(),
                admin.getRole()
        );
    }
    
    @Override
    public List<User> getAllUsers(Integer pageNum, Integer pageSize) {
        Page<User> page = new Page<>(pageNum, pageSize);
        QueryWrapper<User> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByDesc("create_time");
        
        Page<User> userPage = userMapper.selectPage(page, queryWrapper);
        return userPage.getRecords();
    }
    
    @Override
    public List<User> searchUsers(String keyword, Integer status, Integer pageNum, Integer pageSize) {
        Page<User> page = new Page<>(pageNum, pageSize);
        QueryWrapper<User> queryWrapper = new QueryWrapper<>();
        
        if (StringUtils.hasText(keyword)) {
            queryWrapper.and(wrapper -> 
                wrapper.like("username", keyword)
                       .or()
                       .like("email", keyword)
                       .or()
                       .like("phone", keyword)
            );
        }
        
        if (status != null) {
            queryWrapper.eq("status", status);
        }
        
        queryWrapper.orderByDesc("create_time");
        
        Page<User> userPage = userMapper.selectPage(page, queryWrapper);
        return userPage.getRecords();
    }
    
    @Override
    public boolean updateUser(UserUpdateRequestDTO updateRequest) {
        if (updateRequest.getUserId() == null) {
            throw new RuntimeException("用户ID不能为空 / User ID cannot be empty");
        }
        
        User user = userMapper.selectById(updateRequest.getUserId());
        if (user == null) {
            throw new RuntimeException("用户不存在 / User not found");
        }
        
        // 更新用户信息
        if (StringUtils.hasText(updateRequest.getUsername())) {
            user.setUsername(updateRequest.getUsername());
        }
        if (StringUtils.hasText(updateRequest.getEmail())) {
            user.setEmail(updateRequest.getEmail());
        }
        if (StringUtils.hasText(updateRequest.getPhone())) {
            user.setPhone(updateRequest.getPhone());
        }
        if (updateRequest.getStatus() != null) {
            user.setStatus(updateRequest.getStatus());
        }
        if (updateRequest.getSex() != null) {
            user.setSex(updateRequest.getSex());
        }
        if (StringUtils.hasText(updateRequest.getDesc())) {
            user.setDesc(updateRequest.getDesc());
        }
        if (updateRequest.getIsPrivate() != null) {
            user.setIsPrivate(updateRequest.getIsPrivate());
        }
        
        user.setUpdateTime(new Date());
        
        int result = userMapper.updateById(user);
        return result > 0;
    }
    
    @Override
    public boolean toggleUserStatus(Long userId, Integer status) {
        User user = userMapper.selectById(userId);
        if (user == null) {
            throw new RuntimeException("用户不存在 / User not found");
        }
        
        user.setStatus(status);
        user.setUpdateTime(new Date());
        
        int result = userMapper.updateById(user);
        return result > 0;
    }
    
    @Override
    public User getUserDetails(Long userId) {
        return userMapper.selectById(userId);
    }
    
    @Override
    public void initDefaultAdmin() {
        // 检查是否已存在默认管理员
        Optional<Admin> existingAdmin = adminMapper.findByUsername("admin");
        if (existingAdmin.isPresent()) {
            log.info("默认管理员账号已存在 / Default admin account already exists");
            return;
        }
        
        // 创建默认管理员账号
        Admin defaultAdmin = new Admin();
        defaultAdmin.setUsername("admin");
        defaultAdmin.setPassword(passwordEncoder.encode("admin123")); // 默认密码 / Default password
        defaultAdmin.setEmail("admin@dana.live");
        defaultAdmin.setRealName("系统管理员 / System Administrator");
        defaultAdmin.setRole("SUPER_ADMIN");
        defaultAdmin.setStatus(1);
        defaultAdmin.setCreateTime(new Date());
        defaultAdmin.setUpdateTime(new Date());
        
        adminMapper.insert(defaultAdmin);
        log.info("默认管理员账号创建成功 / Default admin account created successfully");
        log.info("用户名: admin, 密码: admin123 / Username: admin, Password: admin123");
    }
} 