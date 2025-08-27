package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.RoomBan;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface RoomBanMapper extends BaseMapper<RoomBan> {
    /**
     * 获取房间禁言列表
     */
    @Select("select * from room_ban where room_id = #{roomId} limit #{pageSize} offset #{offset}")
    List<RoomBan> getBanList(@Param("roomId") Long roomId,
                             @Param("pageSize") Integer pageSize,
                             @Param("offset") Integer offset);

    /**
     * 检查用户是否被禁言
     */
    @Select("select * from room_ban where room_id = #{roomId} and user_id = #{userId}")
    RoomBan checkUserBanned(@Param("roomId") Long roomId, @Param("userId") Long userId);
}