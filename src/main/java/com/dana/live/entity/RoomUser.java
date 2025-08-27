package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("room_user")
public class RoomUser {
    /** 主键ID */
    @TableId("id")
    private String id;
    /** 房间ID */
    @TableField("room_id")
    private String roomId;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 角色：OWNER-房主，ADMIN-管理员，MEMBER-成员 */
    @TableField("is_online")
    private Integer isOnline;
    @TableField("role")
    private String role;
    /** 状态(1在线 0离线) */
    @TableField("status")
    private Integer status;
    /** 进入时间 */
    @TableField("enter_time")
    private Date enterTime;
    /** 离开时间 */
    @TableField("leave_time")
    private Date leaveTime;
    /** 最后活跃时间 */
    @TableField("last_active_time")
    private Date lastActiveTime;
}