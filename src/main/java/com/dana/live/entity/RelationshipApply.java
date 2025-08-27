package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("relationship_apply")
public class RelationshipApply {
    /** ID */
    @TableId("id")
    private Long id;
    /** 申请者ID */
    @TableField("applicant_id")
    private Long applicantId;
    /** 目标ID */
    @TableField("target_id")
    private Long targetId;
    /** 申请类型(1CP申请 2好友申请) */
    @TableField("type")
    private Integer type;
    /** 状态(0待处理 1已同意 2已拒绝 3已取消) */
    @TableField("status")
    private Integer status;
    /** 申请原因 */
    @TableField("reason")
    private String reason;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
}