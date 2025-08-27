package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.ChatRecord;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.time.LocalDate;
import java.util.List;

@Mapper
public interface ChatRecordMapper extends BaseMapper<ChatRecord> {

    /**
     * 统计两个用户之间的聊天消息数量
     */
    @Select("SELECT COUNT(*) FROM chat_record " +
            "WHERE ((sender_id = #{senderId} AND receiver_id = #{receiverId}) " +
            "   OR (sender_id = #{receiverId} AND receiver_id = #{senderId})) " +
            "  AND DATE(create_time) = #{startDate}")
    Integer countChatMessages(
            @Param("senderId") String senderId,
            @Param("receiverId") String receiverId,
            @Param("startDate") LocalDate startDate);

    /**
     * 计算消息回复率
     */
    @Select("SELECT " +
            "  CASE WHEN COUNT(*) = 0 THEN 0 " +
            "       ELSE (SELECT COUNT(*) FROM chat_record " +
            "             WHERE sender_id = #{receiverId} AND receiver_id = #{senderId}) / COUNT(*) " +
            "  END AS reply_rate " +
            "FROM chat_record " +
            "WHERE sender_id = #{senderId} AND receiver_id = #{receiverId}")
    Double calculateReplyRate(
            @Param("senderId") String senderId,
            @Param("receiverId") String receiverId);

    /**
     * 查询用户最近的聊天对象
     */
    @Select("SELECT DISTINCT " +
            "  CASE WHEN sender_id = #{userId} THEN receiver_id ELSE sender_id END AS partner_id " +
            "FROM chat_record " +
            "WHERE sender_id = #{userId} OR receiver_id = #{userId} " +
            "ORDER BY create_time DESC " +
            "LIMIT #{limit}")
    List<String> selectRecentChatPartners(
            @Param("userId") String userId,
            @Param("limit") Integer limit);
}