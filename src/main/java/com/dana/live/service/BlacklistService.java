package com.dana.live.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.dana.live.entity.UserBlacklist;

public interface BlacklistService extends IService<UserBlacklist> {
    void addToBlacklist(Long userId, Long blockedId);
    void removeFromBlacklist(Long userId, Long blockedId);
    boolean isInBlacklist(Long userId, Long targetId);

    boolean updateBlacklist(String tuid, String type);
}
