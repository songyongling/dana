package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.UserExt;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

/**
 * 用户额外信息Mapper
 */
@Mapper
public interface UserExtMapper extends BaseMapper<UserExt> {

    /**
     * 根据用户ID查询额外信息
     * @param userId 用户ID
     * @return 用户额外信息
     */
    @Select("select * from user_ext where user_id = #{userId} limit 1")
    UserExt selectByUserId(@Param("userId") Long userId);
}