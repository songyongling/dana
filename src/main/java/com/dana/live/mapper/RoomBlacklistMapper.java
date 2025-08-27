package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.RoomBlacklist;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface RoomBlacklistMapper extends BaseMapper<RoomBlacklist> {
    /**
     * 获取房间黑名单列表
     */
    @Select("SELECT * FROM room_blacklist WHERE room_id = #{roomId} ORDER BY create_time DESC LIMIT #{pageSize} OFFSET #{offset}")
    List<RoomBlacklist> getBlacklist(@Param("roomId") Long roomId,
                                     @Param("pageSize") Integer pageSize,
                                     @Param("offset") Integer offset);
                                     
    /**
     * 检查用户是否在黑名单中
     */
    @Select("SELECT COUNT(*) FROM room_blacklist WHERE room_id = #{roomId} AND user_id = #{userId}")
    Integer checkUserBlacklisted(@Param("roomId") Long roomId, @Param("userId") Long userId);
}