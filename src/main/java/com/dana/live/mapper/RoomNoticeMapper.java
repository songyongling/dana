package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.RoomNotice;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface RoomNoticeMapper extends BaseMapper<RoomNotice> {

    /**
     * 根据房间ID查询公告列表
     */
    @Select("select * from room_notice where room_id = #{roomId}")
    List<RoomNotice> selectByRoomId(@Param("roomId") String roomId);
}