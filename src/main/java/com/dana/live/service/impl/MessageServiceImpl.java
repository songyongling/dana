package com.dana.live.service.impl;

import cn.hutool.json.JSONUtil;
import com.dana.live.entity.Gift;
import com.dana.live.entity.Message;
import com.dana.live.entity.User;
import com.dana.live.enums.MessageStatus;
import com.dana.live.enums.MessageType;
import com.dana.live.mapper.GiftMapper;
import com.dana.live.mapper.MessageMapper;
import com.dana.live.mapper.UserMapper;
import com.dana.live.service.MessageService;
import com.dana.live.service.PushService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.CompletableFuture;

/**
 * 消息服务实现类
 */
@Service
@Slf4j
public class MessageServiceImpl implements MessageService {

    @Autowired
    private MessageMapper messageMapper;

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private GiftMapper giftMapper;

    @Autowired
    private PushService pushService;

    @Override
    @Async("messageExecutor")
    public void sendGiftMessage(String senderId, String receiverId, String giftId, Integer count) {
        // 异步获取用户和礼物信息
        CompletableFuture<User> senderFuture = CompletableFuture.supplyAsync(() ->
                userMapper.selectById(senderId)
        );

        CompletableFuture<Gift> giftFuture = CompletableFuture.supplyAsync(() ->
                giftMapper.selectById(giftId)
        );

        CompletableFuture.allOf(senderFuture, giftFuture).join();

        try {
            User sender = senderFuture.get();
            Gift gift = giftFuture.get();

            // 构建消息内容
            String title = "收到新礼物";
            String content = String.format("%s送给你%d个%s",
                    sender.getUsername(), count, gift.getName());

            // 构建扩展数据
            Map<String, Object> extData = new HashMap<>();
            extData.put("senderId", senderId);
            extData.put("senderNickname", sender.getUsername());
            extData.put("senderAvatar", sender.getAvatar());
            extData.put("giftId", giftId);
            extData.put("giftName", gift.getName());
            extData.put("giftIcon", gift.getIcon());
            extData.put("count", count);

            // 保存消息
            Message message = new Message();
            message.setId(UUID.randomUUID().toString().replace("-", ""));
            message.setReceiverId(receiverId);
            message.setTitle(title);
            message.setContent(content);
            message.setType(MessageType.GIFT.getCode());
            message.setStatus(MessageStatus.UNREAD.getCode());
            message.setCreateTime(new Date());
            message.setExtData(JSONUtil.toJsonStr(extData));

            messageMapper.insert(message);

            // 推送通知
            pushNotification(receiverId, title, content);
        } catch (Exception e) {
            log.error("发送礼物消息失败，senderId={}, receiverId={}, giftId={}",
                    senderId, receiverId, giftId, e);
        }
    }

    // 推送通知（实际实现可能调用第三方推送服务）
    private void pushNotification(String receiverId, String title, String content) {
        try {
            // 构建推送参数
            Map<String, Object> params = new HashMap<>();
            params.put("userId", receiverId);
            params.put("title", title);
            params.put("content", content);
            params.put("pushType", "MESSAGE");

            // 调用推送服务
            pushService.sendPushNotification(params);
        } catch (Exception e) {
            log.error("推送通知失败，receiverId={}", receiverId, e);
        }
    }
}
