package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

/**
 * 用户贵族信息表
 * 对应表：user_noble
 */
@Data
@TableName("user_noble")
public class UserNoble {
    /** 记录ID */
    @TableId("id")
    private String id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 当前等级（0=非贵族） */
    @TableField("current_level")
    private Integer currentLevel;
    /** 激活时间 */
    @TableField("activate_time")
    private Date activateTime;
    /** 过期时间（null=永久） */
    @TableField("expire_time")
    private Date expireTime;
    /** 距离下一等级积分 */
    @TableField("remaining_points")
    private Long remainingPoints;
    /** 状态：1-有效，0-过期 */
    @TableField("status")
    private Integer status;
}