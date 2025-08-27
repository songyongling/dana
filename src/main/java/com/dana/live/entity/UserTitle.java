package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

@Data
@TableName("user_title")
public class UserTitle {
    @TableId
    private Long id;
    @TableField("user_id")
    private Long userId;
    @TableField("title_id")
    private Integer titleId;
    @TableField("obtain_time")
    private Date obtainTime;
    private Integer status;
}