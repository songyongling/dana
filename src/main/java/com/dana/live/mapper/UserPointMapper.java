package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.UserPoint;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface UserPointMapper extends BaseMapper<UserPoint> {
    /**
     * 查询用户积分并加行锁（防止并发扣减）
     */
    @Select("SELECT * FROM user_point WHERE user_id = #{userId} FOR UPDATE")
    UserPoint selectForUpdate(@Param("userId") String userId);
}
