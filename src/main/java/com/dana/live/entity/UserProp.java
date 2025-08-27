package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

/**
 * 用户道具关联表
 * 对应表：user_prop
 */
@Data
@TableName("user_prop")
public class UserProp {
    /** 记录ID */
    @TableId("id")
    private String id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 道具ID */
    @TableField("prop_id")
    private String propId;
    /** 是否佩戴：1-是，0-否 */
    @TableField("is_wearing")
    private Integer isWearing;
    /** 获取时间 */
    @TableField("obtain_time")
    private Date obtainTime;
    /** 过期时间（null=永久） */
    @TableField("expire_time")
    private Date expireTime;
    /** 状态：1-有效，0-已过期 */
    @TableField("update_at")
    private Date updateAt;
    @TableField("status")
    private Integer status;
}