package com.dana.live.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.dana.live.entity.Interaction;

import java.util.List;

public interface InteractionService extends IService<Interaction> {
    List<Interaction> getInteractionList(Long userId, Integer pageSize, Integer pageNum);
    Interaction getLatestInteraction(Long userId);
    int countUnreadInteractions(Long receiverId);
    boolean markAsRead(Long receiverId, List<Long> interactionIds);
    boolean createInteraction(Long senderId, Long receiverId, Integer type,
                              String content, Long targetId);
}