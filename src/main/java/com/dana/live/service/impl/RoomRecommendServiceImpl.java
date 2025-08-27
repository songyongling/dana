package com.dana.live.service.impl;

import com.dana.live.dto.RoomDTO;
import com.dana.live.entity.Room;
import com.dana.live.entity.UserExt;
import com.dana.live.mapper.RoomMapper;
import com.dana.live.mapper.UserExtMapper;
import com.dana.live.service.RoomRecommendService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class RoomRecommendServiceImpl implements RoomRecommendService {

    @Autowired
    private RoomMapper roomMapper;

    @Autowired
    private UserExtMapper userExtMapper; // 用于查询用户兴趣标签

    @Override
    public List<RoomDTO> getHomePageRecommend(String userId, int limit) {
        List<Room> rooms;

        // 1. 若有用户ID，优先按用户兴趣标签推荐
        if (userId != null && !userId.isEmpty()) {
            UserExt userExt = userExtMapper.selectByUserId(Long.valueOf(userId));
            if (userExt != null && userExt.getInterests() != null && !userExt.getInterests().isEmpty()) {
                // 兴趣标签格式示例："music,game" → 分割为列表
                List<String> interests = Arrays.asList(userExt.getInterests().split("\\s*,\\s*"));
                rooms = roomMapper.selectByInterest(interests.toArray(new String[]{}), limit);
                // 若兴趣推荐不足，则补充热门房间
                if (rooms.size() < limit) {
                    int remain = limit - rooms.size();
                    List<Room> hotRooms = roomMapper.selectRecommendRooms(remain);
                    rooms.addAll(hotRooms);
                }
                return convertToDTO(rooms);
            }
        }

        // 2. 无用户ID或无兴趣标签，推荐热门房间
        rooms = roomMapper.selectRecommendRooms(limit);
        return convertToDTO(rooms);
    }

    /**
     * 实体类转DTO（隐藏敏感字段）
     */
    private List<RoomDTO> convertToDTO(List<Room> rooms) {
        return rooms.stream().map(room -> {
            RoomDTO dto = new RoomDTO();
            dto.setRoomId(room.getId() != null ? room.getId().toString() : null);
            dto.setRoomName(room.getRoomName());
            dto.setHostId(room.getUserId().toString());
            dto.setHostName(room.getRoomName());
            dto.setCoverUrl(room.getCoverUrl());
            dto.setOnlineCount(room.getOnlineCount());
            return dto;
        }).collect(Collectors.toList());
    }
}