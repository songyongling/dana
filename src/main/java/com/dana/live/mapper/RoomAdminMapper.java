package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.RoomAdmin;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface RoomAdminMapper extends BaseMapper<RoomAdmin> {
    /**
     * 获取房间管理员列表
     */
    @Select("select * from room_admin where room_id = #{roomId}")
    List<RoomAdmin> getAdminList(@Param("roomId") Long roomId);

    /**
     * 检查用户是否是管理员
     */
    @Select("select count(*) from room_admin where room_id = #{roomId} and user_id = #{userId}")
    int checkIsAdmin(@Param("roomId") Long roomId, @Param("userId") Long userId);
}