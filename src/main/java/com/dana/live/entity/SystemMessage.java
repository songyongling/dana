package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

@Data
@TableName("system_message")
public class SystemMessage {
    @TableId(type = IdType.AUTO)
    private Integer id;
    @TableField("tm")
    private String tm;
    @TableField("msg")
    private String msg;
    @TableField("uid")
    private String uid;
    @TableField("nickname")
    private String nickname;
    @TableField("avatar")
    private String avatar;
} 