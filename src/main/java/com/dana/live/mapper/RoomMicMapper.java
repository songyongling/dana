package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.RoomMic;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.util.List;

@Mapper
public interface RoomMicMapper extends BaseMapper<RoomMic> {
    /**
     * 获取房间麦位列表
     */
    @Select("SELECT * FROM room_mic WHERE room_id = #{roomId}")
    List<RoomMic> getMicList(@Param("roomId") Long roomId);

    /**
     * 获取用户所在麦位
     */
    @Select("SELECT * FROM room_mic WHERE room_id = #{roomId} AND user_id = #{userId}")
    RoomMic getMicByUserId(@Param("roomId") Long roomId, @Param("userId") Long userId);
    
    /**
     * 更新麦位用户
     */
    @Update("UPDATE room_mic SET user_id = #{userId} WHERE id = #{micId} AND room_id = #{roomId}")
    int updateMicUser(@Param("micId") Long micId, @Param("roomId") Long roomId, @Param("userId") Long userId);
    
    /**
     * 清空麦位
     */
    @Update("UPDATE room_mic SET user_id = 0 WHERE id = #{micId} AND room_id = #{roomId}")
    int clearMic(@Param("micId") Long micId, @Param("roomId") Long roomId);

    /**
     * 根据房间ID查询麦位列表
     */
    @Select("SELECT * FROM room_mic WHERE room_id = #{roomId}")
    List<RoomMic> selectByRoomId(@Param("roomId") String roomId);
}