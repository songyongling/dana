package com.dana.live.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * 礼物信息VO
 */
@Data
public class GiftInfoVO implements Serializable {
    private static final long serialVersionUID = 1L;

    /**
     * 礼物ID
     */
    private String id;

    /**
     * 礼物名称
     */
    private String name;

    /**
     * 礼物描述
     */
    private String description;

    /**
     * 礼物图标URL
     */
    private String iconUrl;

    /**
     * 礼物动画URL（用于展示动画效果）
     */
    private String animationUrl;

    /**
     * 礼物价格（金币）
     */
    private Long price;

    /**
     * 礼物类型（1-普通礼物，2-特效礼物，3-连击礼物）
     */
    private Integer type;

    /**
     * 礼物排序权重（用于展示排序）
     */
    private Integer weight;

    /**
     * 是否热门礼物
     */
    private Boolean isHot;

    /**
     * 是否新品礼物
     */
    private Boolean isNew;
}