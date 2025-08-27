package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("room_mic")
public class RoomMic {
    /** 麦位ID */
    @TableId("id")
    private Long id;
    /** 房间ID */
    @TableField("room_id")
    private String roomId;
    /** 麦位序号 */
    @TableField("mic_position")
    private Integer micPosition;
    /** 当前用户ID */
    @TableField("user_id")
    private Long userId;
    /** 是否封锁(1是 0否) */
    @TableField("is_blocked")
    private Integer isBlocked;
    /** 麦位标签 */
    @TableField("tag")
    private String tag;
    private String msg;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
}