package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

/**
 * 用户关注行为日志
 */
@Data
@TableName("follow_action_log")
public class FollowActionLog {
    @TableId(type = IdType.AUTO)
    @TableField("id")
    private Long id; // 日志ID
    @TableField("user_id")
    private Long userId; // 执行操作的用户ID
    @TableField("target_user_id")
    private String targetUserId; // 目标用户ID
    @TableField("action_type")
    private Integer actionType; // 操作类型：1-关注，0-取消关注
    @TableField("create_time")
    private Date createTime; // 操作时间
}