package com.dana.live.dto;

import lombok.Data;

import java.util.Date;

/**
 * Feedback response DTO
 */
@Data
public class FeedbackResponseDTO {
    
    /** Feedback ID */
    private Long id;
    
    /** Feedback title */
    private String title;
    
    /** Feedback type */
    private String type;
    
    /** Feedback content */
    private String content;
    
    /** User contact information */
    private String contact;
    
    /** User ID */
    private Long userId;
    
    /** Status: 0-pending, 1-processing, 2-resolved, 3-closed */
    private Integer status;
    
    /** Status text */
    private String statusText;
    
    /** Admin reply */
    private String adminReply;
    
    /** Create time */
    private Date createTime;
    
    /** Update time */
    private Date updateTime;
    
    /** Admin reply time */
    private Date replyTime;
    
    public String getStatusText() {
        if (status == null) return "Unknown";
        switch (status) {
            case 0: return "Pending";
            case 1: return "Processing";
            case 2: return "Resolved";
            case 3: return "Closed";
            default: return "Unknown";
        }
    }
} 