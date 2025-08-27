package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * Feedback table
 */
@Data
@TableName("feedback")
public class Feedback {
    
    /** Feedback ID */
    @TableId("id")
    private Long id;
    
    /** Feedback title */
    @TableField("title")
    private String title;
    
    /** Feedback type */
    @TableField("type")
    private String type;
    
    /** Feedback content */
    @TableField("content")
    private String content;
    
    /** User contact information (optional) */
    @TableField("contact")
    private String contact;
    
    /** User ID (optional, if logged in) */
    @TableField("user_id")
    private Long userId;
    
    /** Device ID for user tracking */
    @TableField("device_id")
    private String deviceId;
    
    /** Status: 0-pending, 1-processing, 2-resolved, 3-closed */
    @TableField("status")
    private Integer status;
    
    /** Create time */
    @TableField("create_time")
    private Date createTime;
    
    /** Update time */
    @TableField("update_time")
    private Date updateTime;
} 