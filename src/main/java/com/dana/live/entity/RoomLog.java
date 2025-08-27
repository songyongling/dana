package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;
import java.util.Date;

@Data
@TableName("room_log")
public class RoomLog {
    @TableId(type = IdType.AUTO)
    private Long id;
    @TableField("room_id")
    private String roomId;
    @TableField("user_id")
    private Long userId;
    @TableField("log_type")
    private String logType;
    @TableField("content")
    private String content;
    @TableField("create_time")
    private Date createTime;
} 