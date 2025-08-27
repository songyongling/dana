package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.util.Date;

@Data
@TableName("gift_wall")
public class GiftWall {
    @TableId
    private Long id;
    @TableField("user_id")
    private Long userId;
    @TableField("total_gift")
    private Integer totalGift;
    @TableField("wall_name")
    private String wallName;
    @TableField("create_time")
    private Date createTime;
    @TableField("update_time")
    private Date updateTime;
}