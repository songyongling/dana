package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.MomentsLike;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface MomentsLikeMapper extends BaseMapper<MomentsLike> {

    /**
     * 统计动态点赞数
     */
    @org.apache.ibatis.annotations.Select(
            "SELECT COUNT(*) FROM moments_like WHERE moment_id = #{momentId} AND status = 1"
    )
    int countLikesByMomentId(@Param("momentId") Long momentId);

    /**
     * 查询用户是否已点赞
     */
    @org.apache.ibatis.annotations.Select(
            "SELECT COUNT(*) > 0 FROM moments_like WHERE user_id = #{userId} AND moment_id = #{momentId} AND status = 1"
    )
    boolean existsLike(@Param("userId") Long userId, @Param("momentId") Long momentId);
}