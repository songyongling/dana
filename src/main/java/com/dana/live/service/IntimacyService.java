package com.dana.live.service;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.entity.UserRelationship;
import com.dana.live.mapper.ChatRecordMapper;
import com.dana.live.mapper.UserRelationshipMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.ZoneId;
import java.time.temporal.ChronoUnit;
import java.util.Date;
import java.util.List;

@Service
public class IntimacyService {

    @Autowired
    private UserRelationshipMapper relationshipMapper;

    @Autowired
    private ChatRecordMapper chatRecordMapper;

    /**
     * 每日定时更新用户亲密度
     */
    @Scheduled(cron = "0 0 2 * * ?")  // 每天凌晨2点执行
    public void updateIntimacy() {
        // 获取所有有互动的用户关系
        List<UserRelationship> relationships = relationshipMapper.selectAllActiveRelationships();

        for (UserRelationship relationship : relationships) {
            // 计算新的亲密度
            int newIntimacy = calculateIntimacy(
                    relationship.getUserId().toString(),
                    relationship.getTargetUserId().toString()
            );

            // 更新亲密度
            relationship.setIntimacy(newIntimacy);
            relationship.setUpdateTime(new Date());
            relationshipMapper.updateById(relationship);
        }
    }

    /**
     * 计算亲密度
     */
    private int calculateIntimacy(String userId, String targetUserId) {
        int intimacy = 0;

        // 1. 基础分（关注即有50分）
        intimacy += 50;

        // 2. 互动分（近30天聊天次数）
        int chatCount = chatRecordMapper.countChatMessages(userId, targetUserId, LocalDate.now().minusDays(30));
        intimacy += Math.min(chatCount * 5, 100);  // 最多100分

        // 3. 共同好友分
        int commonFriends = relationshipMapper.countCommonFriends(userId, targetUserId);
        intimacy += commonFriends * 3;  // 每个共同好友3分

        // 4. 回复率分（对方回复你的消息比例）
        double replyRate = chatRecordMapper.calculateReplyRate(userId, targetUserId);
        intimacy += (int) (replyRate * 100);  // 最高100分

        // 5. 关注时长分（每月增加5分，最多60分）
        long months = calculateFollowMonths(userId, targetUserId);
        intimacy += Math.min(months * 5, 60);

        return intimacy;
    }

    /**
     * 计算关注时长（月数）
     */
    public long calculateFollowMonths(String userId, String targetUserId) {
        // 查询关注时间
        UserRelationship relationship = relationshipMapper.selectOne(
                new QueryWrapper<UserRelationship>()
                        .eq("user_id", userId)
                        .eq("target_user_id", targetUserId)
                        .eq("type", 1)  // 关注类型
                        .eq("status", 1)  // 有效状态
        );

        if (relationship == null || relationship.getCreateTime() == null) {
            return 0;
        }

        // 计算月份差
        LocalDate followDate = relationship.getCreateTime().toInstant()
                .atZone(ZoneId.systemDefault())
                .toLocalDate();

        LocalDate now = LocalDate.now();

        return ChronoUnit.MONTHS.between(followDate, now);
    }
}