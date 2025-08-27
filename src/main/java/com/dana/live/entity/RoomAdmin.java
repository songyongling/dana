package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("room_admin")
public class RoomAdmin {
    /** ID */
    @TableId("id")
    private Long id;
    /** 房间ID */
    @TableField("room_id")
    private String roomId;
    /** 管理员ID */
    @TableField("user_id")
    private Long userId;
    /** 角色类型(1普通管理员 2超级管理员) */
    @TableField("role_type")
    private Integer roleType;
    /** 排序 */
    @TableField("sort")
    private Integer sort;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
}