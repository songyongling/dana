package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

/**
 * 用户关系配置表
 * 对应表：user_relationship_config
 */
@Data
@TableName("user_relationship_config")
public class UserRelationshipConfig {
    /** ID */
    @TableId("id")
    private String id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 是否允许被关注 */
    @TableField("allow_follow")
    private Integer allowFollow;
    /** 是否展示关注列表 */
    @TableField("show_follow_list")
    private Integer showFollowList;
    /** 是否展示粉丝列表 */
    @TableField("show_follower_list")
    private Integer showFollowerList;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
}
