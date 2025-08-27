package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("room_background")
public class RoomBackground {
    /** ID */
    @TableId("id")
    private Long id;
    /** 背景图片URL */
    @TableField("image_url")
    private String imageUrl;
    /** 背景名称 */
    @TableField("name")
    private String name;
    /** 有效期开始时间（毫秒时间戳） */
    @TableField("start_at")
    private Long startAt;
    /** 有效期结束时间（毫秒时间戳） */
    @TableField("end_at")
    private Long endAt;
    /** 排序 */
    @TableField("sort")
    private Integer sort;
    /** 状态(1可用 0不可用) */
    @TableField("status")
    private Integer status;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
}