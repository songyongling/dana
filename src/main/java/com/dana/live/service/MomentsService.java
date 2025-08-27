package com.dana.live.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.dana.live.entity.Moments;

import java.util.List;

public interface MomentsService extends IService<Moments> {
    List<Moments> getMomentsList(Long userId, Integer pageSize, Integer pageNum);
    boolean likeMoment(Long userId, Long momentId);
    boolean cancelLike(Long userId, Long momentId);
    int getLikeCount(Long momentId);
    boolean checkUserLiked(Long userId, Long momentId);
}