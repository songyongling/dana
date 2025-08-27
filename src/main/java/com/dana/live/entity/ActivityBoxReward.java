package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

@Data
@TableName("activity_box_reward")
public class ActivityBoxReward {
    @TableId(type = IdType.AUTO)
    private Integer id;
    @TableField("box_id")
    private Integer boxId;
    @TableField("type")
    private Integer type;
    @TableField("gift_id")
    private Integer giftId;
    @TableField("num_or_day")
    private Integer numOrDay;
    @TableField("worth")
    private Integer worth;
    @TableField("expand")
    private String expand;
    @TableField("channel")
    private Integer channel;
    @TableField("key")
    private String key;
    @TableField("rank_key")
    private String rankKey;
    @TableField("name")
    private String name;
    @TableField("resources")
    private String resources;
    @TableField("sort")
    private Integer sort;
    @TableField("box_type")
    private Integer boxType;
    @TableField("status")
    private Integer status;
} 