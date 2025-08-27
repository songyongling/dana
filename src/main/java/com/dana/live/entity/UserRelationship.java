package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 用户契约关系表
 * 对应表：user_relationship
 */
@Data
@TableName("user_relationship")
public class UserRelationship {
    /** 契约ID */
    @TableId("id")
    private String id;
    /** 发起方用户ID */
    @TableField("user_id")
    private Long userId;
    /** 对方用户ID */
    @TableField("target_user_id")
    private Long targetUserId;
    /** 契约类型：LOVER-情侣，PARTNER-搭档，MENTOR-师徒 */
    @TableField("type")
    private String type;
    /** 是否双向关注：0-否，1-是 */
    @TableField("is_mutual")
    private Integer isMutual;
    /** 状态：1-有效，0-已解除 */
    @TableField("status")
    private Integer status;
    /** 亲密度 */
    @TableField("intimacy")
    private Integer intimacy;
    /** 契约名称 */
    @TableField("contract_name")
    private String contractName;
    /** 建立时间 */
    @TableField("create_time")
    private Date createTime;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
    /** 过期时间（null=永久） */
    @TableField("expire_time")
    private Date expireTime;
}