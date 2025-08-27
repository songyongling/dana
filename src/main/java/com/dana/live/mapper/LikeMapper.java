package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.LikeRecord;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface LikeMapper extends BaseMapper<LikeRecord> {
    /**
     * 统计用户收到的总点赞数（所有作品的有效点赞）
     *
     * @param userId 被点赞的用户ID（作品发布者）
     * @return 总点赞数
     */
    @org.apache.ibatis.annotations.Select(
            "SELECT COUNT(*) FROM like_record WHERE target_id IN (SELECT id FROM post WHERE user_id = #{userId}) AND status = 1"
    )
    int countTotalByUserId(@Param("userId") String userId);

    /**
     * 统计单个对象的点赞数（如某作品的点赞数）
     *
     * @param targetId   被点赞对象ID
     * @param targetType 被点赞对象类型
     * @return 点赞数
     */
    @org.apache.ibatis.annotations.Select(
            "SELECT COUNT(*) FROM like_record WHERE target_id = #{targetId} AND target_type = #{targetType} AND status = 1"
    )
    int countByTarget(@Param("targetId") String targetId, @Param("targetType") String targetType);
}