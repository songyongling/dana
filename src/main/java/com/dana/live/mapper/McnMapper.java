package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.Mcn;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface McnMapper extends BaseMapper<Mcn> {
    /**
     * 根据房间ID查询MCN信息
     */
    @Select("select * from mcn where room_id = #{roomId}")
    Mcn selectByRoomId(@Param("roomId") String roomId);
} 