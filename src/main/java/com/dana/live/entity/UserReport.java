package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("user_report")
public class UserReport {
    /** 举报ID */
    @TableId("id")
    private Long id;
    /** 举报用户ID */
    @TableField("user_id")
    private Long userId;
    /** 被举报目标ID */
    @TableField("target_id")
    private Long targetId;
    /** 目标类型(1用户 2动态 3评论 4群组) */
    @TableField("target_type")
    private Integer targetType;
    /** 举报原因ID */
    @TableField("reason_id")
    private Integer reasonId;
    /** 补充描述 */
    @TableField("description")
    private String description;
    /** 处理状态(1待处理 2已处理 3已驳回) */
    @TableField("status")
    private Integer status;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 处理时间 */
    @TableField("handle_time")
    private Date handleTime;
}
