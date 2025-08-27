package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

/**
 * 用户积分表
 * 对应表：user_point
 */
@Data
@TableName("user_point")
public class UserPoint {
    /** 记录ID */
    @TableId("id")
    private String id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 总积分 */
    @TableField("total_points")
    private Long totalPoints;
    /** 冻结积分 */
    @TableField("freeze_points")
    private Long freezePoints;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
}
