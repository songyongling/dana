package com.dana.live.vo;

import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * 用户信息VO
 */
@Data
public class UserInfoVO implements Serializable {
    private static final long serialVersionUID = 1L;

    /**
     * 用户ID
     */
    private String id;

    /**
     * 昵称
     */
    private String nickname;

    /**
     * 头像URL
     */
    private String avatarUrl;

    /**
     * 封面图URL
     */
    private String coverUrl;

    /**
     * 性别（0-未知，1-男，2-女）
     */
    private Integer gender;

    /**
     * 签名
     */
    private String signature;

    /**
     * 等级
     */
    private Integer level;

    /**
     * 粉丝数
     */
    private Long followerCount;

    /**
     * 关注数
     */
    private Long followingCount;

    /**
     * 获赞数
     */
    private Long likeCount;

    /**
     * 是否关注（当前登录用户对该用户的关注状态）
     */
    private Boolean isFollowed;

    /**
     * 是否主播
     */
    private Boolean isAnchor;

    /**
     * 是否VIP
     */
    private Boolean isVip;

    /**
     * VIP等级
     */
    private Integer vipLevel;

    /**
     * VIP过期时间
     */
    private Date vipExpireTime;

    /**
     * 注册时间
     */
    private Date registerTime;
}