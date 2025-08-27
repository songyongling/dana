package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("interaction")
public class Interaction {
    /** ID */
    @TableId("id")
    private Long id;
    /** 发送者ID */
    @TableField("sender_id")
    private Long senderId;
    /** 接收者ID */
    @TableField("receiver_id")
    private Long receiverId;
    /** 消息类型(1点赞 2评论 3关注 4礼物) */
    @TableField("type")
    private Integer type;
    /** 消息内容 */
    @TableField("content")
    private String content;
    /** 目标ID(如动态ID、评论ID) */
    @TableField("target_id")
    private Long targetId;
    /** 状态(0未读 1已读) */
    @TableField("status")
    private Integer status;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
}