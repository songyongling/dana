package com.dana.live.service;

public interface LikeService {
    /**
     * 统计用户收到的总点赞数（所有作品）
     * @param userId 作品发布者ID
     * @return 总点赞数
     */
    int countLikesByUserId(String userId);

    /**
     * 统计单个对象的点赞数（如某作品）
     * @param targetId 被点赞对象ID
     * @param targetType 被点赞对象类型（post/comment）
     * @return 点赞数
     */
    int countByTarget(String targetId, String targetType);
}
