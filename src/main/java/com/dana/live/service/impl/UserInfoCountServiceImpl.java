package com.dana.live.service.impl;

import com.dana.live.dto.UserProfileCountDTO;
import com.dana.live.entity.User;
import com.dana.live.mapper.UserMapper;
import com.dana.live.service.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class UserInfoCountServiceImpl implements UserInfoCountService {

    @Autowired
    private ConcernService concernService;

    @Autowired
    private PostService postService;

    @Autowired
    private LikeService likeService;

    @Autowired
    private VisitorService visitorService;

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private UserService userService;

    @Override
    public UserProfileCountDTO getUserProfileCount(String userId, String viewerId) {
        UserProfileCountDTO dto = new UserProfileCountDTO();
        dto.setUserId(userId);

        // 1. 查询基础计数（始终可见）
        dto.setPostCount(postService.countByUserId(userId)); // 作品数
        dto.setViewCount(visitorService.countVisitors(userId)); // 主页访问量

        // 2. 查询用户设置（是否为私密账号）
        User user = userMapper.selectById(Long.parseLong(userId));
        if (user != null) {
            dto.setIsPrivate(user.getIsPrivate() == 1);
        } else {
            dto.setIsPrivate(false);
        }

        // 3. 判断查看者与目标用户的关系（是否已关注）
        if (viewerId != null && !viewerId.isEmpty()) {
            dto.setIsFollowing(concernService.isFollowing(viewerId, userId));
        } else {
            dto.setIsFollowing(false); // 未登录用户默认未关注
        }

        // 4. 隐私控制：私密账号仅对粉丝和自己可见关注/粉丝/获赞数
        boolean canSeePrivateCounts = dto.getIsFollowing()
                || (viewerId != null && viewerId.equals(userId));

        if (!dto.getIsPrivate() || canSeePrivateCounts) {
            dto.setFollowCount(concernService.countFollowing(userId)); // 关注数
            dto.setFollowerCount(concernService.countFans(userId)); // 粉丝数
            dto.setLikeCount(likeService.countLikesByUserId(userId)); // 获赞数
        } else {
            // 不可见时设为0或null（根据前端需求）
            dto.setFollowCount(0);
            dto.setFollowerCount(0);
            dto.setLikeCount(0);
        }

        return dto;
    }
}
