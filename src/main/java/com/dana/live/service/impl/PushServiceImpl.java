package com.dana.live.service.impl;

import com.dana.live.entity.Message;
import com.dana.live.service.PushService;
import org.springframework.stereotype.Service;
import com.dana.live.common.config.PushConfig;
import org.springframework.beans.factory.annotation.Autowired;
import lombok.extern.slf4j.Slf4j;

import java.util.List;
import java.util.Map;

/**
 * 推送服务实现（基于腾讯信鸽）
 */
@Service
@Slf4j
public class PushServiceImpl implements PushService {

    @Autowired
    private PushConfig pushConfig;

    @Override
    public void sendPushNotification(Map<String, Object> params) {
        String userId = (String) params.get("userId");
        String title = (String) params.get("title");
        String content = (String) params.get("content");
        String pushType = (String) params.getOrDefault("pushType", "MESSAGE");

        // 创建推送消息
        Message message = new Message();
        message.setTitle(title);
        message.setContent(content);

        // 模拟获取deviceToken（实际应查表）
        String deviceToken = userId + "_token";

        // 模拟推送逻辑
        log.info("[推送] userId={}, deviceToken={}, title={}, content={}, pushType={}, accessId={}, secretKey={}",
                userId, deviceToken, title, content, pushType, pushConfig.getAccessId(), pushConfig.getSecretKey());
    }

    @Override
    public void sendBatchPushNotification(List<String> userIds, String title, String content) {
        if (userIds == null || userIds.isEmpty()) return;
        for (String userId : userIds) {
            java.util.Map<String, Object> param = new java.util.HashMap<>();
            param.put("userId", userId);
            param.put("title", title);
            param.put("content", content);
            param.put("pushType", "BATCH");
            sendPushNotification(param);
        }
    }
}














