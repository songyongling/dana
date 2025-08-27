package com.dana.live.service;

public interface PostService {
    /**
     * 统计用户发布的有效作品数
     * @param userId 用户ID
     * @return 作品总数
     */
    int countByUserId(String userId);
}