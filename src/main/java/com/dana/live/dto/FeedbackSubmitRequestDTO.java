package com.dana.live.dto;

import lombok.Data;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;

/**
 * Feedback submission request DTO
 */
@Data
public class FeedbackSubmitRequestDTO {
    
    /** Feedback title */
    @NotBlank(message = "Feedback title cannot be empty")
    @Size(max = 200, message = "Feedback title cannot exceed 200 characters")
    private String title;
    
    /** Feedback type */
    @NotBlank(message = "Feedback type cannot be empty")
    @Size(max = 50, message = "Feedback type cannot exceed 50 characters")
    private String type;
    
    /** Feedback content */
    @NotBlank(message = "Feedback content cannot be empty")
    @Size(max = 2000, message = "Feedback content cannot exceed 2000 characters")
    private String content;
    
    /** User contact information (optional) */
    @Size(max = 100, message = "Contact information cannot exceed 100 characters")
    private String contact;
    
    /** Device ID for user tracking (optional) */
    @Size(max = 100, message = "Device ID cannot exceed 100 characters")
    private String deviceId;
} 