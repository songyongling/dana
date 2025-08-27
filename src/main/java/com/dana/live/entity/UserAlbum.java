package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

/**
 * 用户相册表
 * 对应表：user_album
 */
@Data
@TableName("user_album")
public class UserAlbum {
    /** 记录ID */
    @TableId("id")
    private String id;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 图片URL */
    @TableField("image_url")
    private String imageUrl;
    /** 缩略图URL */
    @TableField("thumbnail_url")
    private String thumbnailUrl;
    /** 图片描述 */
    @TableField("description")
    private String description;
    /** 排序序号 */
    @TableField("sort_order")
    private Integer sortOrder;
    /** 状态：1-正常，0-已删除 */
    @TableField("status")
    private Integer status;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
}