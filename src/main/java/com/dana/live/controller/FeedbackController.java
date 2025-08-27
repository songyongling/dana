package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.dto.FeedbackSubmitRequestDTO;
import com.dana.live.service.FeedbackService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import javax.validation.Valid;

/**
 * Feedback controller for app clients (no authentication required)
 */
@Slf4j
@RestController
@RequestMapping("/api/v1/feedback")
@Validated
public class FeedbackController {
    
    @Autowired
    private FeedbackService feedbackService;
    
    /**
     * Submit feedback API
     * 
     * @param requestDTO Feedback submission request
     * @param request HTTP request
     * @return Submit result
     */
    @PostMapping("/submit")
    public Result<Long> submitFeedback(@Valid @RequestBody FeedbackSubmitRequestDTO requestDTO,
                                      HttpServletRequest request) {
        try {
            Long feedbackId = feedbackService.submitFeedback(requestDTO, null);
            
            if (feedbackId != null) {
                log.info("Feedback submitted successfully, ID: {}", feedbackId);
                return Result.success(feedbackId);
            } else {
                return Result.error("Failed to submit feedback");
            }
        } catch (Exception e) {
            log.error("Failed to submit feedback: {}", e.getMessage());
            return Result.error("Failed to submit feedback: " + e.getMessage());
        }
    }
    
    /**
     * Get feedback types API
     * 
     * @return Available feedback types
     */
    @GetMapping("/types")
    public Result<String[]> getFeedbackTypes() {
        try {
            String[] types = {
                "Bug Report",
                "Feature Request", 
                "User Experience",
                "Performance Issue",
                "Content Issue",
                "Account Issue",
                "Payment Issue",
                "Other"
            };
            
            return Result.success(types);
        } catch (Exception e) {
            log.error("Failed to get feedback types: {}", e.getMessage());
            return Result.error("Failed to get feedback types: " + e.getMessage());
        }
    }
} 