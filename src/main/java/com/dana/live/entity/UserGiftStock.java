package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("user_gift_stock")
public class UserGiftStock {
    @TableId
    private Long id;
    @TableField("user_id")
    private Long userId;
    @TableField("gift_id")
    private Integer giftId;
    @TableField("total")
    private Integer total;
    @TableField("has_days")
    private Integer hasDays;
    @TableField("created_at")
    private Long createdAt;
    @TableField("updated_at")
    private Long updatedAt;
} 