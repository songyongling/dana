package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("forbid_follow")
public class ForbidFollow {
    @TableId(type = IdType.ASSIGN_UUID)
    @TableField("id")
    private String id; // 主键ID
    @TableField("target_user_id")
    private String targetUserId; // 目标用户ID（设置禁止的用户）
    @TableField("forbidden_user_id")
    private String forbiddenUserId; // 被禁止的用户ID
    @TableField("create_time")
    private Date createTime; // 创建时间
}
