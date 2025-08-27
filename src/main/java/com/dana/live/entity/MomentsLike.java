package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("moments_like")
public class MomentsLike {
    /** 点赞ID */
    @TableId("id")
    private Long id;
    /** 点赞用户ID */
    @TableField("user_id")
    private Long userId;
    /** 动态ID */
    @TableField("moment_id")
    private Long momentId;
    /** 状态(1点赞 0取消) */
    @TableField("status")
    private Integer status;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
}