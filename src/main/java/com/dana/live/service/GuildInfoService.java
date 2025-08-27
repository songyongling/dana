package com.dana.live.service;

import com.dana.live.dto.GuildInfoDTO;

public interface GuildInfoService {
    /**
     * 通过用户ID查询所属公会信息
     */
    GuildInfoDTO getGuildInfoByUserId(String userId);
}
