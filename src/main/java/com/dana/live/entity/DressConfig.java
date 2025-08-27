package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

@Data
@TableName("dress_config")
public class DressConfig {
    @TableId
    private Integer id;
    private String name;
    private String type; // enter, userFrame, chatFrame, wave, others
    private String fusion;
    private String url;
    private String mp4;
    @TableField("point_nine_url")
    private String pointNineUrl;
    private String rtype;
    private Integer status;
    private Integer sort;
    @TableField("create_time")
    private Date createTime;
    @TableField("update_time")
    private Date updateTime;
    @TableField("required_diamond")
    private Integer requiredDiamond;
}
