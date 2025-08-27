package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.RoomBackground;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface RoomBackgroundMapper extends BaseMapper<RoomBackground> {
    /**
     * 获取可用背景列表
     */
    @Select("select * from room_background where status = 1")
    List<RoomBackground> getAvailableBackgrounds();
}