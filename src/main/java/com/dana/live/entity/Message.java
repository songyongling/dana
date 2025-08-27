package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("message")
public class Message {
    /** 消息ID */
    @TableId("id")
    private String id;
    /** 接收者ID */
    @TableField("receiver_id")
    private String receiverId;
    /** 消息标题 */
    @TableField("title")
    private String title;
    /** 消息内容 */
    @TableField("content")
    private String content;
    /** 消息类型 */
    @TableField("type")
    private Integer type; // 消息类型
    /** 消息状态 */
    @TableField("status")
    private Integer status; // 消息状态
    /** 扩展数据（JSON格式） */
    @TableField("ext_data")
    private String extData; // 扩展数据（JSON格式）
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 阅读时间 */
    @TableField("read_time")
    private Date readTime;
}
