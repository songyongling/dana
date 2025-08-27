package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

@Data
@TableName("mcn")
public class Mcn {
    private Long id;
    @TableField("mcn_name")
    private String mcnName;
    @TableField("mcn_cover")
    private String mcnCover;
    @TableField("president_id")
    private Long presidentId;
    @TableField("president_name")
    private String presidentName;
    @TableField("president_pic")
    private String presidentPic;
    @TableField("room_id")
    private String roomId;
    @TableField("create_time")
    private Date createTime;
    @TableField("update_time")
    private Date updateTime;
} 