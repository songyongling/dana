package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.ForbidFollow;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface ForbidFollowMapper extends BaseMapper<ForbidFollow> {
    /**
     * 查询禁止关注记录数
     */
    @Select("SELECT COUNT(*) FROM forbid_follow WHERE target_user_id = #{targetUserId} AND forbidden_user_id = #{forbiddenUserId}")
    int countByTargetAndForbiddenUser(
            @Param("targetUserId") String targetUserId,
            @Param("forbiddenUserId") String forbiddenUserId);
}
