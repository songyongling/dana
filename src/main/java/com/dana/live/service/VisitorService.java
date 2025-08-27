package com.dana.live.service;

public interface VisitorService {

    /**
     * 统计用户主页的访问量（去重后的访问用户数）
     */
    int countVisitors(String userId);
}
