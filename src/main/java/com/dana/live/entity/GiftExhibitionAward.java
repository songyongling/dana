package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

@Data
@TableName("gift_exhibition_award")
public class GiftExhibitionAward {
    /** 奖励ID */
    @TableId("id")
    private Integer id;
    /** 展馆ID */
    @TableField("exhibition_id")
    private Integer exhibitionId;
    /** 奖励类型(1积分 2道具 3虚拟货币) */
    @TableField("award_type")
    private Byte awardType;
    /** 奖励内容 */
    @TableField("award_content")
    private String awardContent;
    /** 领取门槛(礼物价值) */
    @TableField("threshold")
    private Integer threshold;
    /** 状态(1有效 0无效) */
    @TableField("status")
    private Byte status;
}
