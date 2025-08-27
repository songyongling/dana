package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("quick_message")
public class QuickMessage {
    /** ID */
    @TableId("id")
    private Long id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 消息内容 */
    @TableField("content")
    private String content;
    /** 排序 */
    @TableField("sort")
    private Integer sort;
    /** 状态(1启用 0禁用) */
    @TableField("status")
    private Integer status;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
}