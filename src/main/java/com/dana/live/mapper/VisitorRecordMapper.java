package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.VisitorRecord;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface VisitorRecordMapper extends BaseMapper<VisitorRecord> {
    /**
     * 统计某用户主页的独立访客数
     */
    @Select("SELECT COUNT(*) FROM visitor_record WHERE target_user_id = #{targetUserId}")
    int countUniqueVisitors(@Param("targetUserId") String targetUserId);

    /**
     * 统计某用户主页最近N天的独立访客数
     */
    int countRecentVisitors(@Param("targetUserId") String targetUserId, @Param("days") int days);
} 