package com.dana.live.vo;

import lombok.Data;

import java.math.BigDecimal;

/**
 * 用户钱包视图对象
 */
@Data
public class UserWalletVO {
    /**
     * 用户ID
     */
    private String userId;

    /**
     * 金币数量（整数类型，避免精度问题）
     */
    private Long coinTotal;

    /**
     * 钻石数量（整数类型，避免精度问题）
     */
    private Long diamondTotal;

    /**
     * 是否为代理用户
     */
    private Boolean proxyUser;

    /**
     * 金币兑换钻石比例（可选，用于前端显示）
     */
    private BigDecimal goldToDiamondRate;

    /**
     * 上次更新时间（时间戳，毫秒）
     */
    private Long updateTime;

    /**
     * 钱包安全等级（1-低，2-中，3-高）
     */
    private Integer securityLevel;

    /**
     * 是否设置支付密码
     */
    private Boolean hasPayPassword;

    /**
     * 连续登录天数（用于显示额外奖励）
     */
    private Integer consecutiveLoginDays;

    /**
     * 今日是否已签到
     */
    private Boolean hasSignedInToday;
}