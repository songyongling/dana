package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

/**
 * 用户展馆奖励领取记录表
 * 对应表：user_exhibition_award
 */
@Data
@TableName("user_exhibition_award")
public class UserExhibitionAward {
    /** 记录ID */
    @TableId("id")
    private Long id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 展馆ID */
    @TableField("exhibition_id")
    private Integer exhibitionId;
    /** 奖励ID */
    @TableField("award_id")
    private Integer awardId;
    /** 是否已领取(0未领取 1已领取) */
    @TableField("is_received")
    private Integer isReceived;
    /** 领取时间 */
    @TableField("receive_time")
    private Date receiveTime;
}
