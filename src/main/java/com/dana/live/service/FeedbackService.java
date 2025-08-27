package com.dana.live.service;

import com.dana.live.dto.FeedbackSubmitRequestDTO;
import com.dana.live.dto.FeedbackResponseDTO;
import com.dana.live.dto.FeedbackUpdateRequestDTO;
import com.dana.live.entity.Feedback;

import java.util.List;
import java.util.Map;

/**
 * Feedback service interface
 */
public interface FeedbackService {
    
    /**
     * Submit feedback (for app clients, no authentication required)
     */
    Long submitFeedback(FeedbackSubmitRequestDTO requestDTO, Long userId);
    
    /**
     * Get feedback list for admin with pagination and filters
     */
    List<FeedbackResponseDTO> getFeedbackList(String type, Integer status, String keyword, 
                                             Integer pageNum, Integer pageSize);
    
    /**
     * Get total count of feedback with filters
     */
    Long getFeedbackCount(String type, Integer status, String keyword);
    
    /**
     * Get feedback details by ID
     */
    FeedbackResponseDTO getFeedbackById(Long feedbackId);
    
    /**
     * Update feedback by admin (status, reply)
     */
    boolean updateFeedbackByAdmin(FeedbackUpdateRequestDTO requestDTO, Long adminId);
    
    /**
     * Get feedback statistics
     */
    Map<String, Object> getFeedbackStatistics();
    
    /**
     * Delete feedback by ID (admin only)
     */
    boolean deleteFeedback(Long feedbackId);
} 