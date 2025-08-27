package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.dana.live.entity.UserBlacklist;
import com.dana.live.mapper.UserBlacklistMapper;
import com.dana.live.service.BlacklistService;
import com.dana.live.utils.UserUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;

@Service
public class BlacklistServiceImpl extends ServiceImpl<UserBlacklistMapper, UserBlacklist> implements BlacklistService {

    private final UserBlacklistMapper userBlacklistMapper;

    public BlacklistServiceImpl(UserBlacklistMapper userBlacklistMapper) {
        this.userBlacklistMapper = userBlacklistMapper;
    }

    @Override
    @Transactional
    public void addToBlacklist(Long userId, Long blockedId) {
        // 检查是否已在黑名单中
        UserBlacklist blacklist = baseMapper.selectOne(
                new QueryWrapper<UserBlacklist>()
                        .eq("user_id", userId)
                        .eq("blocked_id", blockedId)
        );

        if (blacklist == null) {
            blacklist = new UserBlacklist();
            blacklist.setUserId(userId);
            blacklist.setBlockedId(blockedId);
            blacklist.setStatus(1);
            blacklist.setCreateTime(new Date());
            baseMapper.insert(blacklist);
        } else if (blacklist.getStatus() == 0) {
            blacklist.setStatus(1);
            blacklist.setUpdateTime(new Date());
            baseMapper.updateById(blacklist);
        }
    }

    @Override
    @Transactional
    public void removeFromBlacklist(Long userId, Long blockedId) {
        UserBlacklist blacklist = baseMapper.selectOne(
                new QueryWrapper<UserBlacklist>()
                        .eq("user_id", userId)
                        .eq("blocked_id", blockedId)
                        .eq("status", 1)
        );

        if (blacklist != null) {
            blacklist.setStatus(0);
            blacklist.setUpdateTime(new Date());
            baseMapper.updateById(blacklist);
        }
    }

    @Override
    public boolean isInBlacklist(Long userId, Long targetId) {
        Long count = baseMapper.selectCount(
                new QueryWrapper<UserBlacklist>()
                        .eq("user_id", userId)
                        .eq("blocked_id", targetId)
                        .eq("status", 1)
        );

        return count > 0;
    }

    @Override
    public boolean updateBlacklist(String tuid, String type) {
        //type: 类型，类型String【1.添加 2.移除】
        Long userId = UserUtils.getCurrentUserId();
        if ("1".equals(type)) {
            //添加
            UserBlacklist blacklist = new UserBlacklist();
            blacklist.setUserId(userId);
            blacklist.setBlockedId(Long.valueOf(tuid));
            blacklist.setStatus(1);
            blacklist.setCreateTime(new Date());
            return baseMapper.insert(blacklist) > 0;
        } else if ("2".equals(type)) {
            //移除
            UserBlacklist blacklist = new UserBlacklist();
            blacklist.setUserId(userId);
            blacklist.setBlockedId(Long.valueOf(tuid));
            blacklist.setStatus(0);
            blacklist.setUpdateTime(new Date());
            return baseMapper.updateById(blacklist) > 0;
        }
        return false;
    }
}
