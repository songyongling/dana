package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("room_share")
public class RoomShare {
    /** ID */
    @TableId("id")
    private Long id;
    /** 房间ID */
    @TableField("room_id")
    private String roomId;
    /** 分享用户ID */
    @TableField("user_id")
    private Long userId;
    /** 分享类型(0微信 1QQ 2微博等) */
    @TableField("share_type")
    private Integer shareType;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
}