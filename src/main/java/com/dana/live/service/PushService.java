package com.dana.live.service;

import java.util.Map;

public interface PushService {
    /**
     * 发送推送通知
     * @param params 推送参数
     */
    void sendPushNotification(Map<String, Object> params);

    /**
     * 发送批量推送通知
     * @param userIds 用户ID列表
     * @param title 标题
     * @param content 内容
     */
    void sendBatchPushNotification(
            java.util.List<String> userIds,
            String title,
            String content
    );
}
