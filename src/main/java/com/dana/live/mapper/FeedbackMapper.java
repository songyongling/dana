package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.Feedback;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.util.Date;
import java.util.List;

/**
 * Feedback data access layer
 */
@Mapper
public interface FeedbackMapper extends BaseMapper<Feedback> {
    
    /**
     * Get feedback list with pagination and filters
     */
    @Select("<script>" +
            "SELECT * FROM feedback " +
            "WHERE 1=1 " +
            "<if test='type != null and type != \"\"'>" +
            "  AND type = #{type} " +
            "</if>" +
            "<if test='status != null'>" +
            "  AND status = #{status} " +
            "</if>" +
            "<if test='keyword != null and keyword != \"\"'>" +
            "  AND (title LIKE CONCAT('%', #{keyword}, '%') OR content LIKE CONCAT('%', #{keyword}, '%')) " +
            "</if>" +
            "ORDER BY create_time DESC " +
            "LIMIT #{offset}, #{size}" +
            "</script>")
    List<Feedback> selectFeedbackList(@Param("type") String type, 
                                     @Param("status") Integer status, 
                                     @Param("keyword") String keyword,
                                     @Param("offset") Integer offset, 
                                     @Param("size") Integer size);
    
    /**
     * Count feedback with filters
     */
    @Select("<script>" +
            "SELECT COUNT(1) FROM feedback " +
            "WHERE 1=1 " +
            "<if test='type != null and type != \"\"'>" +
            "  AND type = #{type} " +
            "</if>" +
            "<if test='status != null'>" +
            "  AND status = #{status} " +
            "</if>" +
            "<if test='keyword != null and keyword != \"\"'>" +
            "  AND (title LIKE CONCAT('%', #{keyword}, '%') OR content LIKE CONCAT('%', #{keyword}, '%')) " +
            "</if>" +
            "</script>")
    Long countFeedback(@Param("type") String type, 
                      @Param("status") Integer status, 
                      @Param("keyword") String keyword);
    
    /**
     * Update feedback status and admin reply
     */
    @Update("UPDATE feedback SET status = #{status}, admin_reply = #{adminReply}, " +
            "admin_id = #{adminId}, reply_time = #{replyTime}, update_time = #{updateTime} " +
            "WHERE id = #{feedbackId}")
    int updateFeedbackByAdmin(@Param("feedbackId") Long feedbackId,
                             @Param("status") Integer status,
                             @Param("adminReply") String adminReply,
                             @Param("adminId") Long adminId,
                             @Param("replyTime") Date replyTime,
                             @Param("updateTime") Date updateTime);
    
    /**
     * Get feedback statistics by type
     */
    @Select("SELECT type, COUNT(1) as count FROM feedback GROUP BY type ORDER BY count DESC")
    List<Object> getFeedbackStatsByType();
    
    /**
     * Get feedback statistics by status
     */
    @Select("SELECT status, COUNT(1) as count FROM feedback GROUP BY status")
    List<Object> getFeedbackStatsByStatus();
} 