package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

/**
 * 用户财富等级表
 * 对应表：user_wealth_level
 */
@Data
@TableName("user_wealth_level")
public class UserWealthLevel {
    /** 记录ID */
    @TableId("id")
    private String id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 当前等级 */
    @TableField("current_level")
    private Integer currentLevel;
    /** 当前财富值 */
    @TableField("current_wealth")
    private Long currentWealth;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
}