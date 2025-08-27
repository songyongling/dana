package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.dana.live.entity.Moments;
import com.dana.live.entity.MomentsLike;
import com.dana.live.mapper.MomentsMapper;
import com.dana.live.mapper.MomentsLikeMapper;
import com.dana.live.service.MomentsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Service
public class MomentsServiceImpl extends ServiceImpl<MomentsMapper, Moments> implements MomentsService {

    @Autowired
    private MomentsMapper momentsMapper;

    @Autowired
    private MomentsLikeMapper likeMapper;

    @Override
    public List<Moments> getMomentsList(Long userId, Integer pageSize, Integer pageNum) {
        return momentsMapper.selectMomentsList(userId, pageSize, pageNum);
    }

    @Override
    @Transactional
    public boolean likeMoment(Long userId, Long momentId) {
        // 检查是否已点赞
        if (likeMapper.existsLike(userId, momentId)) {
            // 如果已点赞且状态为取消，则更新状态
            MomentsLike like = likeMapper.selectOne(
                    new QueryWrapper<MomentsLike>()
                            .eq("user_id", userId)
                            .eq("moment_id", momentId)
            );

            if (like.getStatus() == 0) {
                like.setStatus(1);
                like.setUpdateTime(new Date());
                return likeMapper.updateById(like) > 0;
            }

            return true;
        }

        // 新增点赞记录
        MomentsLike like = new MomentsLike();
        like.setUserId(userId);
        like.setMomentId(momentId);
        like.setStatus(1);
        like.setCreateTime(new Date());

        return likeMapper.insert(like) > 0;
    }

    @Override
    @Transactional
    public boolean cancelLike(Long userId, Long momentId) {
        MomentsLike like = likeMapper.selectOne(
                new QueryWrapper<MomentsLike>()
                        .eq("user_id", userId)
                        .eq("moment_id", momentId)
                        .eq("status", 1)
        );

        if (like != null) {
            like.setStatus(0);
            like.setUpdateTime(new Date());
            return likeMapper.updateById(like) > 0;
        }

        return true;
    }

    @Override
    public int getLikeCount(Long momentId) {
        return likeMapper.countLikesByMomentId(momentId);
    }

    @Override
    public boolean checkUserLiked(Long userId, Long momentId) {
        return likeMapper.existsLike(userId, momentId);
    }
}