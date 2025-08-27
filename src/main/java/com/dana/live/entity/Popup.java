package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;
import java.util.Date;

@Data
@TableName("popup")
public class Popup {
    @TableId(type = IdType.AUTO)
    private Integer id;
    @TableField("room_id")
    private String roomId;
    @TableField("content")
    private String content;
    @TableField("image_url")
    private String imageUrl;
    @TableField("link_url")
    private String linkUrl;
    @TableField("type")
    private String type;
    @TableField("sort")
    private Integer sort;
    @TableField("status")
    private Integer status;
    @TableField("create_time")
    private Date createTime;
    @TableField("update_time")
    private Date updateTime;
    @TableField("platform")
    private String platform;
    @TableField("packages")
    private String packages;
    @TableField("position")
    private String position;
    @TableField("pic_w")
    private String picW;
    @TableField("pic_h")
    private String picH;
    @TableField("channel")
    private String channel;
} 