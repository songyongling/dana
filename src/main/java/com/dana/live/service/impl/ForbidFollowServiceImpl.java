package com.dana.live.service.impl;

import com.dana.live.mapper.ForbidFollowMapper;
import com.dana.live.service.ForbidFollowService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class ForbidFollowServiceImpl implements ForbidFollowService {

    @Autowired
    private ForbidFollowMapper forbidFollowMapper;

    @Override
    public boolean isForbidden(String currentUserId, String targetUserId) {
        // 查询目标用户是否将当前用户加入关注黑名单
        int count = forbidFollowMapper.countByTargetAndForbiddenUser(targetUserId, currentUserId);
        return count > 0; // 存在记录则表示被禁止
    }
}
