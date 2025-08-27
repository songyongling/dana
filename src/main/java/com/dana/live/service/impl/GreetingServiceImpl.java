package com.dana.live.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.dana.live.entity.Greeting;
import com.dana.live.mapper.GreetingMapper;
import com.dana.live.service.GreetingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Collections;
import java.util.Date;
import java.util.List;

@Service
public class GreetingServiceImpl extends ServiceImpl<GreetingMapper, Greeting> implements GreetingService {

    @Autowired
    private GreetingMapper greetingMapper;

    @Override
    public List<Greeting> getGreetingList(Long userId, Integer pageSize, Integer pageNum) {
        // TODO: 实现新用户打招呼列表逻辑
        return Collections.emptyList();
    }

    @Override
    public int countUnreadGreetings(Long receiverId) {
        return greetingMapper.countUnreadByReceiverId(receiverId);
    }

    @Override
    @Transactional
    public boolean markAsRead(Long receiverId, List<Long> greetingIds) {
        if (greetingIds == null || greetingIds.isEmpty()) {
            return true;
        }

        // 更新状态为已读
        return baseMapper.update(null, new com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper<Greeting>()
                .set("status", 1)
                .eq("receiver_id", receiverId)
                .in("id", greetingIds)) > 0;
    }

    @Override
    @Transactional
    public boolean sendGreeting(Long senderId, Long receiverId, String content) {
        Greeting greeting = new Greeting();
        greeting.setSenderId(senderId);
        greeting.setReceiverId(receiverId);
        greeting.setContent(content);
        greeting.setStatus(0); // 未读
        greeting.setCreateTime(new Date());

        return save(greeting);
    }
}