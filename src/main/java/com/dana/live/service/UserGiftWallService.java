package com.dana.live.service;

import com.dana.live.vo.GiftWallListVO;
import com.dana.live.vo.GiftWallVO;

public interface UserGiftWallService {

    /**
     * 获取礼物图鉴
     * @param uid 用户ID
     * @return 礼物图鉴
     */
    GiftWallListVO getProfileGiftWall(String uid);

    /**
     * 获取用户礼物墙
     * @param userId 用户ID
     * @param page 页码
     * @param size 每页数量
     * @param sortType 排序类型
     * @return 礼物墙
     */
    GiftWallVO getUserGiftWall(String userId, Integer page, Integer size, String sortType);
}
