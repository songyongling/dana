package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.dto.AdminLoginRequestDTO;
import com.dana.live.dto.AdminLoginResponseDTO;
import com.dana.live.dto.UserUpdateRequestDTO;
import com.dana.live.dto.FeedbackResponseDTO;
import com.dana.live.dto.FeedbackUpdateRequestDTO;
import com.dana.live.entity.User;
import com.dana.live.service.AdminService;
import com.dana.live.service.FeedbackService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import javax.validation.Valid;
import javax.validation.constraints.Min;
import javax.validation.constraints.NotNull;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 管理员控制器
 * Admin controller
 */
@Slf4j
@RestController
@RequestMapping("/api/v1/admin")
@Validated
public class AdminController {
    
    @Autowired
    private AdminService adminService;
    
    @Autowired
    private FeedbackService feedbackService;
    
    /**
     * 管理员登录
     * Admin login API
     * 
     * @param loginRequest 登录请求 / Login request
     * @param request HTTP请求 / HTTP request
     * @return 登录响应 / Login response
     */
    @PostMapping("/login")
    public Result<AdminLoginResponseDTO> login(@Valid @RequestBody AdminLoginRequestDTO loginRequest,
                                               HttpServletRequest request) {
        try {
            String clientIp = getClientIp(request);
            AdminLoginResponseDTO response = adminService.login(loginRequest, clientIp);
            log.info("管理员登录成功 / Admin login successful: {}", loginRequest.getUsername());
            return Result.success(response);
        } catch (Exception e) {
            log.error("管理员登录失败 / Admin login failed: {}", e.getMessage());
            return Result.error("登录失败: " + e.getMessage() + " / Login failed: " + e.getMessage());
        }
    }
    
    /**
     * 获取所有用户列表（分页）
     * Get all users API with pagination
     * 
     * @param pageNum 页码 / Page number
     * @param pageSize 页面大小 / Page size
     * @return 用户列表 / User list
     */
    @GetMapping("/users")
    public Result<Map<String, Object>> getAllUsers(
            @RequestParam(value = "pageNum", defaultValue = "1") @Min(1) Integer pageNum,
            @RequestParam(value = "pageSize", defaultValue = "20") @Min(1) Integer pageSize) {
        try {
            List<User> users = adminService.getAllUsers(pageNum, pageSize);
            
            Map<String, Object> response = new HashMap<>();
            response.put("users", users);
            response.put("pageNum", pageNum);
            response.put("pageSize", pageSize);
            response.put("total", users.size());
            
            log.info("获取用户列表成功 / Get users list successful, pageNum: {}, pageSize: {}", pageNum, pageSize);
            return Result.success(response);
        } catch (Exception e) {
            log.error("获取用户列表失败 / Get users list failed: {}", e.getMessage());
            return Result.error("获取用户列表失败: " + e.getMessage() + " / Get users list failed: " + e.getMessage());
        }
    }
    
    /**
     * 搜索用户
     * Search users API
     * 
     * @param keyword 搜索关键词 / Search keyword
     * @param status 用户状态 / User status
     * @param pageNum 页码 / Page number
     * @param pageSize 页面大小 / Page size
     * @return 用户列表 / User list
     */
    @GetMapping("/users/search")
    public Result<Map<String, Object>> searchUsers(
            @RequestParam(value = "keyword", required = false) String keyword,
            @RequestParam(value = "status", required = false) Integer status,
            @RequestParam(value = "pageNum", defaultValue = "1") @Min(1) Integer pageNum,
            @RequestParam(value = "pageSize", defaultValue = "20") @Min(1) Integer pageSize) {
        try {
            List<User> users = adminService.searchUsers(keyword, status, pageNum, pageSize);
            
            Map<String, Object> response = new HashMap<>();
            response.put("users", users);
            response.put("pageNum", pageNum);
            response.put("pageSize", pageSize);
            response.put("keyword", keyword);
            response.put("status", status);
            response.put("total", users.size());
            
            log.info("搜索用户成功 / Search users successful, keyword: {}, status: {}", keyword, status);
            return Result.success(response);
        } catch (Exception e) {
            log.error("搜索用户失败 / Search users failed: {}", e.getMessage());
            return Result.error("搜索用户失败: " + e.getMessage() + " / Search users failed: " + e.getMessage());
        }
    }
    
    /**
     * 更新用户信息
     * Set/Update user info API
     * 
     * @param updateRequest 更新请求 / Update request
     * @return 更新结果 / Update result
     */
    @PostMapping("/users/update")
    public Result<Boolean> updateUser(@Valid @RequestBody UserUpdateRequestDTO updateRequest) {
        try {
            boolean success = adminService.updateUser(updateRequest);
            if (success) {
                log.info("更新用户信息成功 / Update user info successful, userId: {}", updateRequest.getUserId());
                return Result.success(true);
            } else {
                return Result.error("更新用户信息失败 / Update user info failed");
            }
        } catch (Exception e) {
            log.error("更新用户信息失败 / Update user info failed: {}", e.getMessage());
            return Result.error("更新用户信息失败: " + e.getMessage() + " / Update user info failed: " + e.getMessage());
        }
    }
    
    /**
     * 禁用/启用用户
     * Toggle user status API
     * 
     * @param userId 用户ID / User ID
     * @param status 状态 / Status
     * @return 操作结果 / Operation result
     */
    @PostMapping("/users/{userId}/status")
    public Result<Boolean> toggleUserStatus(
            @PathVariable @NotNull Long userId,
            @RequestParam @NotNull Integer status) {
        try {
            boolean success = adminService.toggleUserStatus(userId, status);
            if (success) {
                String statusText = status == 1 ? "启用" : "禁用";
                log.info("{}用户成功 / {} user successful, userId: {}", statusText, status == 1 ? "Enable" : "Disable", userId);
                return Result.success(true);
            } else {
                return Result.error("操作失败 / Operation failed");
            }
        } catch (Exception e) {
            log.error("切换用户状态失败 / Toggle user status failed: {}", e.getMessage());
            return Result.error("操作失败: " + e.getMessage() + " / Operation failed: " + e.getMessage());
        }
    }
    
    /**
     * 获取用户详细信息
     * Get user details API
     * 
     * @param userId 用户ID / User ID
     * @return 用户详细信息 / User details
     */
    @GetMapping("/users/{userId}")
    public Result<User> getUserDetails(@PathVariable @NotNull Long userId) {
        try {
            User user = adminService.getUserDetails(userId);
            if (user != null) {
                log.info("获取用户详细信息成功 / Get user details successful, userId: {}", userId);
                return Result.success(user);
            } else {
                return Result.error("用户不存在 / User not found");
            }
        } catch (Exception e) {
            log.error("获取用户详细信息失败 / Get user details failed: {}", e.getMessage());
            return Result.error("获取用户详细信息失败: " + e.getMessage() + " / Get user details failed: " + e.getMessage());
        }
    }
    
    /**
     * 管理员信息
     * Admin info API
     */
    @GetMapping("/info")
    public Result<Map<String, String>> getAdminInfo() {
        Map<String, String> info = new HashMap<>();
        info.put("message", "管理员模块已初始化 / Admin module initialized");
        info.put("defaultUsername", "admin");
        info.put("defaultPassword", "admin123");
        return Result.success(info);
    }
    
    // ================ Feedback Management APIs ================
    
    /**
     * Get feedback list with pagination and filters
     * 
     * @param type Feedback type filter
     * @param status Feedback status filter
     * @param keyword Search keyword
     * @param pageNum Page number
     * @param pageSize Page size
     * @return Feedback list
     */
    @GetMapping("/feedback/list")
    public Result<Map<String, Object>> getFeedbackList(
            @RequestParam(value = "type", required = false) String type,
            @RequestParam(value = "status", required = false) Integer status,
            @RequestParam(value = "keyword", required = false) String keyword,
            @RequestParam(value = "pageNum", defaultValue = "1") @Min(1) Integer pageNum,
            @RequestParam(value = "pageSize", defaultValue = "20") @Min(1) Integer pageSize) {
        try {
            List<FeedbackResponseDTO> feedbackList = feedbackService.getFeedbackList(
                    type, status, keyword, pageNum, pageSize);
            Long total = feedbackService.getFeedbackCount(type, status, keyword);
            
            Map<String, Object> response = new HashMap<>();
            response.put("list", feedbackList);
            response.put("pageNum", pageNum);
            response.put("pageSize", pageSize);
            response.put("total", total);
            response.put("totalPages", (total + pageSize - 1) / pageSize);
            
            log.info("Get feedback list successful, pageNum: {}, pageSize: {}, total: {}", 
                    pageNum, pageSize, total);
            return Result.success(response);
        } catch (Exception e) {
            log.error("Get feedback list failed: {}", e.getMessage());
            return Result.error("Get feedback list failed: " + e.getMessage());
        }
    }
    
    /**
     * Get feedback details by ID
     * 
     * @param feedbackId Feedback ID
     * @return Feedback details
     */
    @GetMapping("/feedback/{feedbackId}")
    public Result<FeedbackResponseDTO> getFeedbackDetails(@PathVariable @NotNull Long feedbackId) {
        try {
            FeedbackResponseDTO feedback = feedbackService.getFeedbackById(feedbackId);
            if (feedback != null) {
                log.info("Get feedback details successful, feedbackId: {}", feedbackId);
                return Result.success(feedback);
            } else {
                return Result.error("Feedback not found");
            }
        } catch (Exception e) {
            log.error("Get feedback details failed: {}", e.getMessage());
            return Result.error("Get feedback details failed: " + e.getMessage());
        }
    }
    
    /**
     * Update feedback (admin reply and status)
     * 
     * @param updateRequest Update request
     * @return Update result
     */
    @PostMapping("/feedback/update")
    public Result<Boolean> updateFeedback(@Valid @RequestBody FeedbackUpdateRequestDTO updateRequest) {
        try {
            // Get admin ID from security context (you may need to implement this)
            // For now, using a placeholder admin ID
            Long adminId = 1L; // TODO: Get from JWT token
            
            boolean success = feedbackService.updateFeedbackByAdmin(updateRequest, adminId);
            if (success) {
                log.info("Update feedback successful, feedbackId: {}", updateRequest.getFeedbackId());
                return Result.success(true);
            } else {
                return Result.error("Update feedback failed");
            }
        } catch (Exception e) {
            log.error("Update feedback failed: {}", e.getMessage());
            return Result.error("Update feedback failed: " + e.getMessage());
        }
    }
    
    /**
     * Delete feedback by ID
     * 
     * @param feedbackId Feedback ID
     * @return Delete result
     */
    @DeleteMapping("/feedback/{feedbackId}")
    public Result<Boolean> deleteFeedback(@PathVariable @NotNull Long feedbackId) {
        try {
            boolean success = feedbackService.deleteFeedback(feedbackId);
            if (success) {
                log.info("Delete feedback successful, feedbackId: {}", feedbackId);
                return Result.success(true);
            } else {
                return Result.error("Delete feedback failed");
            }
        } catch (Exception e) {
            log.error("Delete feedback failed: {}", e.getMessage());
            return Result.error("Delete feedback failed: " + e.getMessage());
        }
    }
    
    /**
     * Get feedback statistics
     * 
     * @return Statistics data
     */
    @GetMapping("/feedback/statistics")
    public Result<Map<String, Object>> getFeedbackStatistics() {
        try {
            Map<String, Object> statistics = feedbackService.getFeedbackStatistics();
            log.info("Get feedback statistics successful");
            return Result.success(statistics);
        } catch (Exception e) {
            log.error("Get feedback statistics failed: {}", e.getMessage());
            return Result.error("Get feedback statistics failed: " + e.getMessage());
        }
    }
    
    /**
     * Get client IP address
     */
    private String getClientIp(HttpServletRequest request) {
        String ip = request.getHeader("X-Forwarded-For");
        if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("Proxy-Client-IP");
        }
        if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("WL-Proxy-Client-IP");
        }
        if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("HTTP_CLIENT_IP");
        }
        if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("HTTP_X_FORWARDED_FOR");
        }
        if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getRemoteAddr();
        }
        return ip;
    }
} 