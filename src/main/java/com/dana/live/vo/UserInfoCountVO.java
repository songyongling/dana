package com.dana.live.vo;

import lombok.Data;

/**
 * 用户资料页统计信息VO
 */
@Data
public class UserInfoCountVO {

    /**
     * 访客数
     */
    private Integer visitor;

    /**
     * 粉丝数
     */
    private Integer fans;

    /**
     * 送出礼物总数
     */
    private Integer send;

    /**
     * 收到礼物总数
     */
    private Integer recived;
}
