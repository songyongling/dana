package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.Post;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface PostMapper extends BaseMapper<Post> {
    /**
     * 统计用户发布的有效作品数
     * @param userId 用户ID
     * @return 有效作品总数（status=1）
     */
    @org.apache.ibatis.annotations.Select(
            "SELECT COUNT(*) FROM post WHERE user_id = #{userId} AND status = 1"
    )
    int countValidByUserId(@Param("userId") String userId);
}