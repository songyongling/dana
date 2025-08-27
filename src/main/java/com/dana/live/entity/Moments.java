package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

@Data
@TableName("moments")
public class Moments {
    /** 动态ID */
    @TableId("id")
    private Long id;
    /** 发布用户ID */
    @TableField("user_id")
    private Long userId;
    /** 动态内容 */
    @TableField("content")
    private String content;
    /** 媒体类型(0纯文本 1图片 2视频) */
    @TableField("media_type")
    private Integer mediaType;
    /** 媒体地址 */
    @TableField("media_url")
    private String mediaUrl;
    /** 位置信息 */
    @TableField("location")
    private String location;
    /** 状态(1正常 0已删除) */
    @TableField("status")
    private Integer status;
    /** 创建时间 */
    @TableField("create_time")
    private java.util.Date createTime;
    /** 更新时间 */
    @TableField("update_time")
    private java.util.Date updateTime;
    private Integer likeCount;
    private Integer isLiked;
}