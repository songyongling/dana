package com.dana.live.vo;

import lombok.Data;

import java.io.Serializable;
import java.util.Date;
import java.util.Map;

/**
 * 消息视图对象
 */
@Data
public class MessageVO implements Serializable {
    private static final long serialVersionUID = 1L;

    /**
     * 消息ID
     */
    private String id;

    /**
     * 接收者ID
     */
    private String receiverId;

    /**
     * 消息标题
     */
    private String title;

    /**
     * 消息内容
     */
    private String content;

    /**
     * 消息类型（1-系统消息，2-礼物消息，3-评论消息，4-关注消息，5-点赞消息）
     */
    private Integer type;

    /**
     * 消息类型描述
     */
    private String typeDesc;

    /**
     * 消息状态（0-未读，1-已读，2-已删除）
     */
    private Integer status;

    /**
     * 消息状态描述
     */
    private String statusDesc;

    /**
     * 扩展数据（JSON格式）
     */
    private Map<String, Object> extData;

    /**
     * 创建时间
     */
    private Date createTime;

    /**
     * 创建时间格式化字符串
     */
    private String createTimeStr;

    /**
     * 阅读时间
     */
    private Date readTime;
}