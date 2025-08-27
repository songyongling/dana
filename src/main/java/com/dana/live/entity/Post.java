package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

/**
 * 用户作品实体（如动态、帖子、视频）
 */
@Data
@TableName("post")
public class Post {
    /** 作品ID */
    @TableId("id")
    private String id;
    /** 发布者ID */
    @TableField("user_id")
    private Long userId;
    /** 作品内容 */
    @TableField("content")
    private String content;
    /** 类型：post-帖子，video-视频，image-图片 */
    @TableField("type")
    private String type;
    /** 状态：1-正常，0-删除，2-隐藏 */
    @TableField("status")
    private Integer status;
    /** 点赞数（冗余） */
    @TableField("like_count")
    private Integer likeCount;
    /** 发布时间 */
    @TableField("create_time")
    private Date createTime;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
}