package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.ImUser;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface ImUserMapper extends BaseMapper<ImUser> {
    @Select(
            "SELECT * FROM im_user WHERE user_id = #{userId} LIMIT 1"
    )
    ImUser selectByUserId(@Param("userId") Long userId);

    @Select(
            "SELECT * FROM im_user WHERE im_user_id = #{imUserId} LIMIT 1"
    )
    ImUser selectByImUserId(@Param("imUserId") String imUserId);
}