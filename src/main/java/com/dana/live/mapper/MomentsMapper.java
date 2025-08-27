package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.Moments;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface MomentsMapper extends BaseMapper<Moments> {
    @org.apache.ibatis.annotations.Select(
            "SELECT * FROM moments WHERE user_id = #{userId} ORDER BY create_time DESC LIMIT #{pageSize} OFFSET #{pageNum}"
    )
    List<Moments> selectMomentsList(
            @Param("userId") Long userId,
            @Param("pageSize") Integer pageSize,
            @Param("pageNum") Integer pageNum
    );
}