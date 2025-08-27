package com.dana.live.service;

import com.dana.live.dto.RoomDTO;
import java.util.List;

public interface RoomRecommendService {
    /**
     * 获取首页房间推荐
     * @param userId 可选，用户ID（用于个性化推荐）
     * @param limit 推荐数量
     * @return 房间推荐列表
     */
    List<RoomDTO> getHomePageRecommend(String userId, int limit);
}