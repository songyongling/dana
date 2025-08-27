package com.dana.live.dto;

import lombok.Data;

import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

/**
 * Feedback update request DTO for admin operations
 */
@Data
public class FeedbackUpdateRequestDTO {
    
    /** Feedback ID */
    @NotNull(message = "Feedback ID cannot be null")
    private Long feedbackId;
    
    /** Status: 0-pending, 1-processing, 2-resolved, 3-closed */
    private Integer status;
    
    /** Admin reply */
    @Size(max = 2000, message = "Admin reply cannot exceed 2000 characters")
    private String adminReply;
} 