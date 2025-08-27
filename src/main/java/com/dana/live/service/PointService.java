package com.dana.live.service;

public interface PointService {
    /**
     * 扣减用户积分
     * @param userId 用户ID
     * @param amount 扣减数量（必须为正数）
     * @return 扣减成功返回true，否则返回false（如积分不足）
     */
    boolean deductPoints(String userId, Long amount);
}
