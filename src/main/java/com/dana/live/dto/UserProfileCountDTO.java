package com.dana.live.dto;

import lombok.Data;

@Data
public class UserProfileCountDTO {
    private String userId; // 用户ID
    private Integer followCount; // 关注数
    private Integer followerCount; // 粉丝数
    private Integer postCount; // 作品数
    private Integer likeCount; // 获赞数
    private Integer viewCount; // 主页访问量
    private Boolean isFollowing; // 查看者是否已关注该用户
    private Boolean isPrivate; // 用户是否为私密账号
}
