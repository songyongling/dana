package com.dana.live.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.dana.live.entity.Interaction;
import com.dana.live.mapper.InteractionMapper;
import com.dana.live.service.InteractionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Collections;
import java.util.Date;
import java.util.List;

@Service
public class InteractionServiceImpl extends ServiceImpl<InteractionMapper, Interaction> implements InteractionService {

    @Autowired
    private InteractionMapper interactionMapper;

    @Override
    public List<Interaction> getInteractionList(Long userId, Integer pageSize, Integer pageNum) {
        // TODO: 实现互动消息列表逻辑
        return Collections.emptyList();
    }

    @Override
    public Interaction getLatestInteraction(Long userId) {
        // TODO: 实现获取最新互动消息逻辑
        return new Interaction();
    }

    @Override
    public int countUnreadInteractions(Long receiverId) {
        return interactionMapper.countUnreadByReceiverId(receiverId);
    }

    @Override
    @Transactional
    public boolean markAsRead(Long receiverId, List<Long> interactionIds) {
        if (interactionIds == null || interactionIds.isEmpty()) {
            return true;
        }

        // 更新状态为已读
        return baseMapper.update(null, new com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper<Interaction>()
                .set("status", 1)
                .eq("receiver_id", receiverId)
                .in("id", interactionIds)) > 0;
    }

    @Override
    @Transactional
    public boolean createInteraction(Long senderId, Long receiverId, Integer type,
                                     String content, Long targetId) {
        Interaction interaction = new Interaction();
        interaction.setSenderId(senderId);
        interaction.setReceiverId(receiverId);
        interaction.setType(type);
        interaction.setContent(content);
        interaction.setTargetId(targetId);
        interaction.setStatus(0); // 未读
        interaction.setCreateTime(new Date());

        return save(interaction);
    }
}