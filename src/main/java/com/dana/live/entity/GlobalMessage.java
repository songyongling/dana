package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;
import java.util.Date;

@Data
@TableName("global_message")
public class GlobalMessage {
    @TableId(type = IdType.AUTO)
    private Integer id;
    @TableField("msg")
    private String msg;
    @TableField("headline_id")
    private String headlineId;
    @TableField("coin")
    private String coin;
    @TableField("uid")
    private String uid;
    @TableField("coinrank")
    private String coinrank;
    @TableField("nickname")
    private String nickname;
    @TableField("avatar")
    private String avatar;
    @TableField("countdown")
    private String countdown;
    @TableField("live_uid")
    private String liveUid;
    @TableField("tm")
    private String tm;
    @TableField("is_headline")
    private Integer isHeadline; // 1-头条 0-普通
    @TableField("create_time")
    private Date createTime;
} 