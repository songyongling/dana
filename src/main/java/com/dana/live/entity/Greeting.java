package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("greeting")
public class Greeting {
    /** ID */
    @TableId("id")
    private Long id;
    /** 发送者ID */
    @TableField("sender_id")
    private Long senderId;
    /** 接收者ID */
    @TableField("receiver_id")
    private Long receiverId;
    /** 打招呼内容 */
    @TableField("content")
    private String content;
    /** 状态(0未读 1已读 2已回复) */
    @TableField("status")
    private Integer status;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
}