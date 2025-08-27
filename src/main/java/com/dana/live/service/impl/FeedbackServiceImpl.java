package com.dana.live.service.impl;

import com.dana.live.dto.FeedbackSubmitRequestDTO;
import com.dana.live.dto.FeedbackResponseDTO;
import com.dana.live.dto.FeedbackUpdateRequestDTO;
import com.dana.live.entity.Feedback;
import com.dana.live.mapper.FeedbackMapper;
import com.dana.live.service.FeedbackService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * Feedback service implementation
 */
@Slf4j
@Service
public class FeedbackServiceImpl implements FeedbackService {
    
    @Autowired
    private FeedbackMapper feedbackMapper;
    
    @Override
    public Long submitFeedback(FeedbackSubmitRequestDTO requestDTO, Long userId) {
        try {
            Feedback feedback = new Feedback();
            feedback.setTitle(requestDTO.getTitle());
            feedback.setType(requestDTO.getType());
            feedback.setContent(requestDTO.getContent());
            feedback.setContact(requestDTO.getContact());
            feedback.setDeviceId(requestDTO.getDeviceId());
            feedback.setUserId(userId);
            feedback.setStatus(0); // 0-pending
            feedback.setCreateTime(new Date());
            feedback.setUpdateTime(new Date());
            
            int result = feedbackMapper.insert(feedback);
            if (result > 0) {
                log.info("Feedback submitted successfully, ID: {}", feedback.getId());
                return feedback.getId();
            }
            return null;
        } catch (Exception e) {
            log.error("Failed to submit feedback: {}", e.getMessage());
            throw new RuntimeException("Failed to submit feedback");
        }
    }
    
    @Override
    public List<FeedbackResponseDTO> getFeedbackList(String type, Integer status, String keyword, 
                                                    Integer pageNum, Integer pageSize) {
        try {
            int offset = (pageNum - 1) * pageSize;
            List<Feedback> feedbackList = feedbackMapper.selectFeedbackList(type, status, keyword, offset, pageSize);
            
            return feedbackList.stream().map(this::convertToResponseDTO).collect(Collectors.toList());
        } catch (Exception e) {
            log.error("Failed to get feedback list: {}", e.getMessage());
            throw new RuntimeException("Failed to get feedback list");
        }
    }
    
    @Override
    public Long getFeedbackCount(String type, Integer status, String keyword) {
        try {
            return feedbackMapper.countFeedback(type, status, keyword);
        } catch (Exception e) {
            log.error("Failed to get feedback count: {}", e.getMessage());
            throw new RuntimeException("Failed to get feedback count");
        }
    }
    
    @Override
    public FeedbackResponseDTO getFeedbackById(Long feedbackId) {
        try {
            Feedback feedback = feedbackMapper.selectById(feedbackId);
            if (feedback != null) {
                return convertToResponseDTO(feedback);
            }
            return null;
        } catch (Exception e) {
            log.error("Failed to get feedback by ID {}: {}", feedbackId, e.getMessage());
            throw new RuntimeException("Failed to get feedback details");
        }
    }
    
    @Override
    public boolean updateFeedbackByAdmin(FeedbackUpdateRequestDTO requestDTO, Long adminId) {
        try {
            Date now = new Date();
            Date replyTime = StringUtils.hasText(requestDTO.getAdminReply()) ? now : null;
            
            int result = feedbackMapper.updateFeedbackByAdmin(
                    requestDTO.getFeedbackId(),
                    requestDTO.getStatus(),
                    requestDTO.getAdminReply(),
                    adminId,
                    replyTime,
                    now
            );
            
            if (result > 0) {
                log.info("Feedback updated successfully by admin {}, feedback ID: {}", 
                        adminId, requestDTO.getFeedbackId());
                return true;
            }
            return false;
        } catch (Exception e) {
            log.error("Failed to update feedback by admin: {}", e.getMessage());
            throw new RuntimeException("Failed to update feedback");
        }
    }
    
    @Override
    public Map<String, Object> getFeedbackStatistics() {
        try {
            Map<String, Object> stats = new HashMap<>();
            
            // Get statistics by type
            List<Object> typeStats = feedbackMapper.getFeedbackStatsByType();
            stats.put("typeStats", typeStats);
            
            // Get statistics by status
            List<Object> statusStats = feedbackMapper.getFeedbackStatsByStatus();
            stats.put("statusStats", statusStats);
            
            // Get total count
            Long totalCount = feedbackMapper.countFeedback(null, null, null);
            stats.put("totalCount", totalCount);
            
            return stats;
        } catch (Exception e) {
            log.error("Failed to get feedback statistics: {}", e.getMessage());
            throw new RuntimeException("Failed to get feedback statistics");
        }
    }
    
    @Override
    public boolean deleteFeedback(Long feedbackId) {
        try {
            int result = feedbackMapper.deleteById(feedbackId);
            if (result > 0) {
                log.info("Feedback deleted successfully, ID: {}", feedbackId);
                return true;
            }
            return false;
        } catch (Exception e) {
            log.error("Failed to delete feedback {}: {}", feedbackId, e.getMessage());
            throw new RuntimeException("Failed to delete feedback");
        }
    }
    
    /**
     * Convert Feedback entity to FeedbackResponseDTO
     */
    private FeedbackResponseDTO convertToResponseDTO(Feedback feedback) {
        FeedbackResponseDTO responseDTO = new FeedbackResponseDTO();
        BeanUtils.copyProperties(feedback, responseDTO);
        return responseDTO;
    }
} 