package com.dana.live.vo;

import lombok.Data;

@Data
public class UserRelationVO {
    private String userId; // 用户ID
    private String username; // 用户名
    private String avatar; // 头像
    private Integer gender; // 性别
    private Boolean isFollowing; // 当前用户是否关注对方
    private Boolean isFollowedBy; // 对方是否关注当前用户
    private Boolean isBlocked; // 当前用户是否屏蔽对方
    private Integer intimacy; // 亲密度
}
