package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;

import java.util.Date;

@Data
@TableName("room_notice")
public class RoomNotice {
    /** ID */
    @TableId("id")
    private Long id;
    /** 房间ID */
    @TableField("room_id")
    private String roomId;
    /** 公告内容 */
    @TableField("content")
    private String content;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
}