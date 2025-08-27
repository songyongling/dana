package com.dana.live.service.impl;

import com.dana.live.mapper.LikeMapper;
import com.dana.live.service.LikeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class LikeServiceImpl implements LikeService {

    @Autowired
    private LikeMapper likeMapper;

    @Override
    public int countLikesByUserId(String userId) {
        // 统计用户所有作品收到的有效点赞数
        return likeMapper.countTotalByUserId(userId);
    }

    @Override
    public int countByTarget(String targetId, String targetType) {
        // 统计单个对象的有效点赞数
        return likeMapper.countByTarget(targetId, targetType);
    }
}