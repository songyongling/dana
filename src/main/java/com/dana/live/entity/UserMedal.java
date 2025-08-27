package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

@Data
@TableName("user_medal")
public class UserMedal {
    @TableId
    private Long id;
    @TableField("user_id")
    private Long userId;
    @TableField("medal_id")
    private Integer medalId;
    @TableField("obtain_time")
    private Date obtainTime;
    private Integer status;
}
