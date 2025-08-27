package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

/**
 * 用户标签关联表
 * 对应表：user_tag
 */
@Data
@TableName("user_tag")
public class UserTag {
    /** 记录ID */
    @TableId("id")
    private String id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 标签ID */
    @TableField("tag_id")
    private Integer tagId;
    /** 排序序号 */
    @TableField("sort_order")
    private Integer sortOrder;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
}
