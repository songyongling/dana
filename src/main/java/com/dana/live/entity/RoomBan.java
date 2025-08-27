package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("room_ban")
public class RoomBan {
    /** ID */
    @TableId("id")
    private Long id;
    /** 房间ID */
    @TableField("room_id")
    private String roomId;
    /** 被禁言用户ID */
    @TableField("user_id")
    private Long userId;
    /** 操作管理员ID */
    @TableField("admin_id")
    private Long adminId;
    /** 禁言类型(0临时 1永久) */
    @TableField("ban_type")
    private Integer banType;
    /** 禁言到期时间 */
    @TableField("expire_time")
    private Date expireTime;
    /** 禁言原因 */
    @TableField("reason")
    private String reason;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
}