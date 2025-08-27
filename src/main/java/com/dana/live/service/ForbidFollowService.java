package com.dana.live.service;

public interface ForbidFollowService {
    /**
     * 检查当前用户是否被目标用户禁止关注
     */
    boolean isForbidden(String currentUserId, String targetUserId);
}
