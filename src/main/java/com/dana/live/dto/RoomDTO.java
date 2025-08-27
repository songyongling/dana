package com.dana.live.dto;

import com.dana.live.entity.Room;
import com.dana.live.entity.RoomAdmin;
import com.dana.live.entity.RoomMic;
import lombok.Data;

import java.util.List;

/**
 * 房间推荐DTO
 */
@Data
public class RoomDTO {
    private String roomId; // 房间ID
    private String roomName; // 房间名称
    private String hostId; // 房主ID
    private String hostName; // 房主昵称
    private String coverUrl; // 封面图
    private Integer onlineCount; // 在线人数
    private String category; // 分类
    private List<RoomMic> micList; // 麦位列表
    private Room room; // 房间信息
    private List<RoomAdmin> adminList; // 房间管理员列
    private int userRole; // 用户角色
}