package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("gift_wall_detail")
public class GiftWallDetail {
    @TableId
    private Long id;
    @TableField("wall_id")
    private Long wallId;
    @TableField("gift_id")
    private Integer giftId;
    @TableField("gift_count")
    private Integer giftCount;
}