package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;
import java.util.Date;

@Data
@TableName("banner_report_log")
public class BannerReportLog {
    @TableId(type = IdType.AUTO)
    private Integer id;
    @TableField("room_id")
    private String roomId;
    @TableField("user_id")
    private Long userId;
    @TableField("content")
    private String content;
    @TableField("action")
    private String action;
    @TableField("pic_url")
    private String picUrl;
    @TableField("create_time")
    private Date createTime;
} 