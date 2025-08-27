package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;
import java.util.Date;

@Data
@TableName("activity_box")
public class ActivityBox {
    @TableId(type = IdType.AUTO)
    private Integer id;
    @TableField("name")
    private String name;
    @TableField("avatar")
    private String avatar;
    @TableField("open_url")
    private String openUrl;
    @TableField("close_url")
    private String closeUrl;
    @TableField("small_open_url")
    private String smallOpenUrl;
    @TableField("small_close_url")
    private String smallCloseUrl;
    @TableField("sort")
    private Integer sort;
    @TableField("create_time")
    private Date createTime;
    @TableField("update_time")
    private Date updateTime;
    @TableField("total_exp")
    private Double totalExp;
    @TableField("box_type")
    private Integer boxType;
    @TableField("status")
    private Integer status;
} 