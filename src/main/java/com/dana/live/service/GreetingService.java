package com.dana.live.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.dana.live.entity.Greeting;

import java.util.List;

public interface GreetingService extends IService<Greeting> {
    List<Greeting> getGreetingList(Long userId, Integer pageSize, Integer pageNum);
    int countUnreadGreetings(Long receiverId);
    boolean markAsRead(Long receiverId, List<Long> greetingIds);
    boolean sendGreeting(Long senderId, Long receiverId, String content);
}