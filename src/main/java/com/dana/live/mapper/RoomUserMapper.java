package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.RoomUser;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.util.List;

@Mapper
public interface RoomUserMapper extends BaseMapper<RoomUser> {
    /**
     * 获取房间在线用户列表
     */
    @Select("SELECT * FROM room_user WHERE room_id = #{roomId} ORDER BY id DESC LIMIT #{pageSize} OFFSET #{offset}")
    List<RoomUser> getOnlineUserList(@Param("roomId") Long roomId,
                                     @Param("pageSize") Integer pageSize,
                                     @Param("offset") Integer offset);

    /**
     * 获取房间管理员列表
     */
    @Select("SELECT * FROM room_user WHERE room_id = #{roomId} AND is_admin = 1")
    List<RoomUser> getAdminList(@Param("roomId") Long roomId);

    /**
     * 更新用户心跳时间
     */
    @Update("UPDATE room_user SET heartbeat = #{now} WHERE room_id = #{roomId} AND user_id = #{userId}")
    int updateHeartbeat(@Param("roomId") Long roomId, @Param("userId") Long userId);

    /**
     * 统计房间在线人数
     */
    @Select("SELECT COUNT(*) FROM room_user WHERE room_id = #{roomId} AND is_online = 1")
    int countOnlineUsers(@Param("roomId") Long roomId);
    
    /**
     * 获取用户最近访问的房间
     */
    @Select("SELECT * FROM room_user WHERE user_id = #{userId} ORDER BY id DESC LIMIT #{limit}")
    List<RoomUser> getRecentRooms(@Param("userId") Long userId, @Param("limit") Integer limit);
    
    /**
     * 用户离开房间
     */
    @Update("UPDATE room_user SET is_online = 0 WHERE room_id = #{roomId} AND user_id = #{userId}")
    int userLeaveRoom(@Param("roomId") Long roomId, @Param("userId") Long userId);

    /**
     * 根据房间ID查询在线用户
     */
    @Select("SELECT * FROM room_user WHERE room_id = #{roomId} AND is_online = 1")
    List<RoomUser> selectOnlineByRoomId(String roomId);
}