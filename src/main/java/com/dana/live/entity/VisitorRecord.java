package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("visitor_record")
public class VisitorRecord {
    /** 记录ID */
    @TableId("id")
    private String id;
    /** 访问者ID */
    @TableField("visitor_id")
    private String visitorId;
    /** 被访问者ID */
    @TableField("target_user_id")
    private String targetUserId;
    /** 访问来源 */
    @TableField("source")
    private String source;
    /** 首次访问时间 */
    @TableField("visit_time")
    private Date visitTime;
    /** 最新访问时间 */
    @TableField("update_time")
    private Date updateTime;
    /** 记录状态：1-有效，0-无效 */
    @TableField("status")
    private Integer status;
} 