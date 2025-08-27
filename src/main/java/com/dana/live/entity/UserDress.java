package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 用户装扮表
 * 对应表：user_dress
 */
@Data
@TableName("user_dress")
public class UserDress {
    /** 记录ID */
    @TableId("id")
    private String id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 装饰ID */
    @TableField("dress_id")
    private Integer dressId;
    /** 状态：1-有效，0-过期 */
    @TableField("status")
    private Integer status;
    /** 是否使用中：1-是，0-否 */
    @TableField("is_using")
    private Integer isUsing;
    /** 获得时间 */
    @TableField("obtain_time")
    private Date obtainTime;
    /** 过期时间（null=永久） */
    @TableField("expire_time")
    private Date expireTime;
}
