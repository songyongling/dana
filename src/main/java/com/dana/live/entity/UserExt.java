package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

/**
 * 用户额外信息表
 * 对应表：user_ext
 */
@Data
@TableName("user_ext")
public class UserExt {
    /** 主键ID */
    @TableId("id")
    private String id;
    /** 关联用户ID */
    @TableField("user_id")
    private Long userId;
    /** 兴趣标签（逗号分隔） */
    @TableField("interests")
    private String interests;
    /** 个性签名 */
    @TableField("signature")
    private String signature;
    /** 是否允许陌生人私信：1-是，0-否 */
    @TableField("allow_stranger_msg")
    private Integer allowStrangerMsg;
    /** 国家代码 */
    @TableField("country")
    private String country;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
}