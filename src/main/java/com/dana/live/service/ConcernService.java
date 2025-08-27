package com.dana.live.service;

import com.dana.live.vo.RelationListVO;
import com.dana.live.vo.UserInfoCountVO;
import com.dana.live.vo.UserNumVO;

public interface ConcernService {
    /**
     * 统计用户的关注数（用户关注了多少人）
     */
    int countFollowing(String userId);

    /**
     * 统计用户的粉丝数（多少人关注了该用户）
     */
    int countFans(String userId);

    /**
     * 判断用户是否已关注目标用户
     */
    boolean isFollowing(String userId, String targetUserId);

    boolean visitorAdd(String tuid);

    void followUid(String toUid, String status);

    UserNumVO getMineInfoCount();


    UserInfoCountVO getUserProfileCount(String uid);

    RelationListVO getRelationList(String type, Integer page, String keyword);
}
