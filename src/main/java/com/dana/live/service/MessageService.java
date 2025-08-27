package com.dana.live.service;

/**
 * 消息服务接口
 */
public interface MessageService {

    /**
     * 发送礼物消息
     *
     * @param senderId   发送者ID
     * @param receiverId 接收者ID
     * @param giftId     礼物ID
     * @param count      礼物数量
     */
    void sendGiftMessage(String senderId, String receiverId, String giftId, Integer count);
}
