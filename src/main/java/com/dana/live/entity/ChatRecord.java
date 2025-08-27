package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

/**
 * 聊天记录实体
 */
@Data
@TableName("chat_record")
public class ChatRecord {
    @TableId
    @TableField("id")
    private String id; // 消息ID
    @TableField("sender_id")
    private String senderId; // 发送者ID
    @TableField("receiver_id")
    private String receiverId; // 接收者ID
    @TableField("message_type")
    private Integer messageType; // 消息类型：1-文本，2-图片，3-语音，4-视频，5-文件
    @TableField("content")
    private String content; // 消息内容
    @TableField("status")
    private Integer status; // 状态：1-已发送，2-已接收，3-已读，4-已撤回
    @TableField("create_time")
    private Date createTime; // 创建时间
    @TableField("update_time")
    private Date updateTime; // 更新时间
    @TableField("msg_seq")
    private Long msgSeq; // 消息序列号（用于排序）
    @TableField("extra")
    private String extra; // 扩展字段（JSON格式）
}
