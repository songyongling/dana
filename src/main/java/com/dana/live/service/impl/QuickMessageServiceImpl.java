package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.dana.live.entity.QuickMessage;
import com.dana.live.mapper.QuickMessageMapper;
import com.dana.live.service.QuickMessageService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.List;

@Service
public class QuickMessageServiceImpl extends ServiceImpl<QuickMessageMapper, QuickMessage> implements QuickMessageService {
    private static final Logger logger = LoggerFactory.getLogger(QuickMessageServiceImpl.class);

    private static final int MAX_QUICK_MESSAGES = 10; // 每个用户最多保存的快捷消息数量
    private static final int DEFAULT_STATUS = 1; // 默认状态：启用

    @Autowired
    private QuickMessageMapper quickMessageMapper;

    @Override
    public List<QuickMessage> getQuickMessageList(Long userId) {
        if (userId == null) {
            logger.warn("获取快捷消息列表失败：用户ID为空");
            return Collections.emptyList();
        }

        try {
            // 方式1：使用Mapper自定义方法
            List<QuickMessage> messages = getBaseMapper().selectByUserId(userId);

            // 方式2：使用MP条件构造器（如果自定义方法不可用）
            if (CollectionUtils.isEmpty(messages)) {
                LambdaQueryWrapper<QuickMessage> queryWrapper = new LambdaQueryWrapper<>();
                queryWrapper.eq(QuickMessage::getUserId, userId)
                        .eq(QuickMessage::getStatus, DEFAULT_STATUS)
                        .orderByAsc(QuickMessage::getSort)
                        .orderByDesc(QuickMessage::getCreateTime);

                messages = list(queryWrapper);
            }

            return messages;
        } catch (Exception e) {
            logger.error("获取快捷消息列表异常: userId={}, error={}", userId, e.getMessage(), e);
            return Collections.emptyList();
        }
    }

    @Override
    @Transactional
    public QuickMessage saveQuickMessage(Long userId, String content, Integer sort) {
        if (userId == null || content == null || content.trim().isEmpty()) {
            logger.warn("保存快捷消息失败：参数无效 userId={}, content={}", userId, content);
            return null;
        }

        try {
            // 1. 检查用户已有快捷消息数量
            LambdaQueryWrapper<QuickMessage> countWrapper = new LambdaQueryWrapper<>();
            countWrapper.eq(QuickMessage::getUserId, userId);
            long count = count(countWrapper);

            if (count >= MAX_QUICK_MESSAGES) {
                logger.warn("保存快捷消息失败：超过最大数量限制 userId={}, currentCount={}", userId, count);
                return null;
            }

            // 2. 处理排序值
            if (sort == null) {
                // 如果未提供排序值，使用当前最大排序值+1
                Integer maxSort = getMaxSortByUserId(userId);
                sort = (maxSort == null) ? 1 : (maxSort + 1);
            }

            // 3. 创建并保存新的快捷消息
            QuickMessage quickMessage = new QuickMessage();
            quickMessage.setUserId(userId);
            quickMessage.setContent(content.trim());
            quickMessage.setSort(sort);
            quickMessage.setStatus(DEFAULT_STATUS);

            Date now = new Date();
            quickMessage.setCreateTime(now);
            quickMessage.setUpdateTime(now);

            save(quickMessage);

            return quickMessage;
        } catch (Exception e) {
            logger.error("保存快捷消息异常: userId={}, content={}, error={}", userId, content, e.getMessage(), e);
            return null;
        }
    }

    @Override
    @Transactional
    public boolean deleteQuickMessage(Long userId, Long messageId) {
        if (userId == null || messageId == null) {
            logger.warn("删除快捷消息失败：参数无效 userId={}, messageId={}", userId, messageId);
            return false;
        }

        try {
            // 安全删除：确保只删除当前用户的消息（防止越权操作）
            LambdaUpdateWrapper<QuickMessage> updateWrapper = new LambdaUpdateWrapper<>();
            updateWrapper.eq(QuickMessage::getId, messageId)
                    .eq(QuickMessage::getUserId, userId);

            return remove(updateWrapper);
        } catch (Exception e) {
            logger.error("删除快捷消息异常: userId={}, messageId={}, error={}", userId, messageId, e.getMessage(), e);
            return false;
        }
    }

    @Override
    @Transactional
    public List<QuickMessage> batchSaveQuickMessages(Long userId, List<String> contents) {
        if (userId == null || CollectionUtils.isEmpty(contents)) {
            logger.warn("批量保存快捷消息失败：参数无效 userId={}, contents={}", userId, contents);
            return Collections.emptyList();
        }

        try {
            // 1. 检查用户已有快捷消息数量
            LambdaQueryWrapper<QuickMessage> countWrapper = new LambdaQueryWrapper<>();
            countWrapper.eq(QuickMessage::getUserId, userId);
            long existingCount = count(countWrapper);

            // 计算可以添加的最大数量
            int maxToAdd = MAX_QUICK_MESSAGES - (int) existingCount;
            if (maxToAdd <= 0) {
                logger.warn("批量保存快捷消息失败：已达到最大数量限制 userId={}, currentCount={}", userId, existingCount);
                return Collections.emptyList();
            }

            // 2. 限制添加数量
            List<String> validContents = contents.size() > maxToAdd ?
                    contents.subList(0, maxToAdd) : contents;

            // 3. 获取当前最大排序值
            Integer maxSort = getMaxSortByUserId(userId);
            int startSort = (maxSort == null) ? 1 : (maxSort + 1);

            // 4. 创建消息列表
            List<QuickMessage> messageList = new ArrayList<>(validContents.size());
            Date now = new Date();

            for (int i = 0; i < validContents.size(); i++) {
                String content = validContents.get(i);
                if (content == null || content.trim().isEmpty()) {
                    continue;
                }

                QuickMessage message = new QuickMessage();
                message.setUserId(userId);
                message.setContent(content.trim());
                message.setSort(startSort + i);
                message.setStatus(DEFAULT_STATUS);
                message.setCreateTime(now);
                message.setUpdateTime(now);

                messageList.add(message);
            }

            // 5. 批量保存
            if (!messageList.isEmpty()) {
                // 优先使用自定义批量插入方法
                try {
                    quickMessageMapper.batchInsert(messageList);
                } catch (Exception e) {
                    logger.warn("批量插入方法异常，使用默认saveBatch方法: {}", e.getMessage());
                    saveBatch(messageList);
                }
            }

            return messageList;
        } catch (Exception e) {
            logger.error("批量保存快捷消息异常: userId={}, error={}", userId, e.getMessage(), e);
            return Collections.emptyList();
        }
    }

    /**
     * 获取用户快捷消息的最大排序值
     *
     * @param userId 用户ID
     * @return 最大排序值，如果没有记录则返回null
     */
    private Integer getMaxSortByUserId(Long userId) {
        // 优先使用Mapper方法获取最大排序值
        Integer maxSort = getBaseMapper().getMaxSortByUserId(userId);

        // 如果Mapper方法返回null，则使用条件构造器查询
        if (maxSort == null) {
            LambdaQueryWrapper<QuickMessage> queryWrapper = new LambdaQueryWrapper<>();
            queryWrapper.eq(QuickMessage::getUserId, userId)
                    .orderByDesc(QuickMessage::getSort)
                    .last("LIMIT 1");

            QuickMessage message = getOne(queryWrapper);
            maxSort = message != null ? message.getSort() : null;
        }

        return maxSort;
    }
}