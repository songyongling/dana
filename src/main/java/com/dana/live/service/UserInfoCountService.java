package com.dana.live.service;

import com.dana.live.dto.UserProfileCountDTO;

public interface UserInfoCountService {
    /**
     * 获取用户资料页的数量统计
     */
    UserProfileCountDTO getUserProfileCount(String userId, String viewerId);
}
