package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;
import java.util.Date;

@Data
@TableName("emoji")
public class Emoji {
    @TableId(type = IdType.AUTO)
    private Integer id;
    @TableField("name")
    private String name;
    @TableField("url")
    private String url;
    @TableField("vip")
    private Integer vip;
    @TableField("tag_id")
    private Integer tagId;
    @TableField("status")
    private Integer status;
    @TableField("sort")
    private Integer sort;
    @TableField("img")
    private String img;
    @TableField("type")
    private String type;
    @TableField("error_message")
    private String errorMessage;
    @TableField("create_time")
    private Date createTime;
} 