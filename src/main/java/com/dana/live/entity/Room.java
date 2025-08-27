package com.dana.live.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 房间表
 * 对应表：room
 */
@Data
@TableName("room")
public class Room {
    /** 房间ID */
    @TableId("id")
    private String id;
    /** 房间号 */
    @TableField("room_num")
    private String roomNum;
    /** 房间名称 */
    @TableField("room_name")
    private String roomName;
    private String title;
    /** 房主ID */
    @TableField("user_id")
    private Long userId;
    /** 房间描述 */
    @TableField("`desc`")
    private String desc;
    /** 自由麦序模式(1开启 2关闭) */
    @TableField("free_seat")
    private Integer freeSeat;
    /** 房主昵称 */
    @TableField("user_name")
    private String userName;
    /** 封面图URL */
    @TableField("cover_url")
    private String coverUrl;
    /** 背景图URL */
    @TableField("background_url")
    private String backgroundUrl;
    /** 直播状态(0未开播 1直播中 2已关闭) */
    @TableField("live_status")
    private Integer liveStatus;
    /** 房间密码 */
    @TableField("password")
    private String password;
    /** 房间类型(0公开 1私密) */
    @TableField("room_type")
    private Integer roomType;
    /** 在线人数 */
    @TableField("online_count")
    private Integer onlineCount;
    /** 热度分数 */
    @TableField("hot_score")
    private Integer hotScore;
    /** 标签ID列表(逗号分隔) */
    @TableField("tag_ids")
    private String tagIds;
    /** 状态：0-关闭，1-正常，2-推荐 */
    @TableField("status")
    private Integer status;
    /** 创建时间 */
    @TableField("create_time")
    private Date createTime;
    /** 更新时间 */
    @TableField("update_time")
    private Date updateTime;
    /** 开播时间 */
    @TableField("start_time")
    private Date startTime;
    /** 关播时间 */
    @TableField("end_time")
    private Date endTime;
    /** 欢迎语内容 */
    @TableField("welcome_content")
    private String welcomeContent;
    /** 欢迎消息 */
    @TableField("welcome_msg")
    private String welcomeMsg;
    /** 座位布局配置 */
    @TableField("seat_layout")
    private String seatLayout;
}