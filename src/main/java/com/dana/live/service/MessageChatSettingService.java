package com.dana.live.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.dana.live.entity.MessageChatSetting;

public interface MessageChatSettingService extends IService<MessageChatSetting> {

    /**
     * 获取用户消息设置
     */
    MessageChatSetting getSetting(Long userId);

    /**
     * 屏蔽用户
     */
    void blockUser(Long userId, Long blockedUserId);

    /**
     * 解除屏蔽用户
     */
    void unblockUser(Long userId, Long blockedUserId);
}