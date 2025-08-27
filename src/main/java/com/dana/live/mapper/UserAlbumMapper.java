package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.UserAlbum;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

public interface UserAlbumMapper extends BaseMapper<UserAlbum> {
    /**
     * 查询用户相册的最大排序序号
     */
    @Select("SELECT MAX(sort_order) FROM user_album WHERE user_id = #{userId} AND status = 1")
    Integer selectMaxSortOrder(@Param("userId") String userId);
}
