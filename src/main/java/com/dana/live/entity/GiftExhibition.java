package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("gift_exhibition")
public class GiftExhibition {
    @TableId
    @TableField("id")
    private Integer id;
    @TableField("exhibition_name")
    private String exhibitionName;
    @TableField("cover_image")
    private String coverImage;
    @TableField("start_time")
    private Date startTime;
    @TableField("end_time")
    private Date endTime;
    @TableField("status")
    private Integer status;
    @TableField("description")
    private String description;
}