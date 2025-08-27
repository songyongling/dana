package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.util.Date;

@Data
@TableName("title_config")
public class TitleConfig {
    @TableId
    private Integer id;
    private String name;
    private String icon;
    private String description;
    private Integer sort;
    private Integer status;
    private Date createTime;
    private Date updateTime;
}