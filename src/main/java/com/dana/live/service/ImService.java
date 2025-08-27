package com.dana.live.service;

import com.dana.live.entity.ImUser;
import com.dana.live.entity.PublicChatSetting;
import com.dana.live.entity.Room;

public interface ImService {
    /**
     * 获取IM用户签名
     */
    String generateImUserSig();

    /**
     * 初始化IM用户信息
     */
    ImUser initImUser(Long userId, String nickname, String avatar, Integer gender);

    /**
     * 初始化IM群组
     */
    Room initRoom(String roomId, Long userId, String type, String name);

    /**
     * 启用/禁用公共聊天
     */
    PublicChatSetting enablePublicChat(Long userId, Boolean enable);
}