package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("room_blacklist")
public class RoomBlacklist {
    /** ID */
    @TableId("id")
    private Long id;
    /** 房间ID */
    @TableField("room_id")
    private String roomId;
    /** 用户ID */
    @TableField("user_id")
    private Long userId;
    /** 拉黑原因 */
    @TableField("reason")
    private String reason;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
}