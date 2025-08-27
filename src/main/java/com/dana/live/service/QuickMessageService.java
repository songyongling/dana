package com.dana.live.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.dana.live.entity.QuickMessage;

import java.util.List;

public interface QuickMessageService extends IService<QuickMessage> {
    /**
     * 获取用户快捷消息列表
     * @param userId 用户ID
     * @return 快捷消息列表
     */
    List<QuickMessage> getQuickMessageList(Long userId);
    
    /**
     * 删除快捷消息
     * @param userId 用户ID
     * @param messageId 消息ID
     * @return 是否删除成功
     */
    boolean deleteQuickMessage(Long userId, Long messageId);
    
    /**
     * 保存快捷消息
     * @param userId 用户ID
     * @param content 消息内容
     * @param sort 排序值
     * @return 保存的消息
     */
    QuickMessage saveQuickMessage(Long userId, String content, Integer sort);
    
    /**
     * 批量保存快捷消息
     * @param userId 用户ID
     * @param contents 消息内容列表
     * @return 保存的消息列表
     */
    List<QuickMessage> batchSaveQuickMessages(Long userId, List<String> contents);
}