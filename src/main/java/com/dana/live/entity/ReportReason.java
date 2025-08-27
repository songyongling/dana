package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

@Data
@TableName("report_reason")
public class ReportReason {
    /** 原因ID */
    @TableId("id")
    private Integer id;
    /** 原因类型(1内容类 2用户类 3互动类) */
    @TableField("reason_type")
    private Integer reasonType;
    /** 原因内容 */
    @TableField("reason_content")
    private String reasonContent;
    /** 排序 */
    @TableField("sort")
    private Integer sort;
    /** 状态(1启用 0禁用) */
    @TableField("status")
    private Integer status;
}