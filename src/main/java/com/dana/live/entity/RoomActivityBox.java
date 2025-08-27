package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

@Data
@TableName("room_activity_box")
public class RoomActivityBox {
    @TableId("id")
    private Long id;
    @TableField("room_id")
    private String roomId;
    @TableField("box_id")
    private Integer boxId;
    @TableField("create_time")
    private Date createTime;
} 