package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

/**
 * 点赞记录实体
 */
@Data
@TableName("like_record")
public class LikeRecord {
    /** 记录ID */
    @TableId("id")
    private String id;
    /** 点赞用户ID */
    @TableField("user_id")
    private Long userId;
    /** 被点赞对象ID（如作品ID、评论ID） */
    @TableField("target_id")
    private String targetId;
    /** 被点赞对象类型：post-作品，comment-评论 */
    @TableField("target_type")
    private String targetType;
    /** 点赞时间 */
    @TableField("create_time")
    private java.util.Date createTime;
    /** 状态：1-有效，0-已取消 */
    @TableField("status")
    private Integer status;
}