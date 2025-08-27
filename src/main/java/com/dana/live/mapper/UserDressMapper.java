package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.dto.UserDressJoinVO;
import com.dana.live.entity.UserDress;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface UserDressMapper extends BaseMapper<UserDress> {

    /**
     * 查询用户已拥有的装饰ID
     */
    @Select("SELECT dress_id FROM user_dress WHERE user_id = #{userId} AND status = 1")
    List<Integer> selectOwnedDressIds(@Param("userId") Long userId);

    /**
     * 查询用户正在使用的装饰ID
     */
    @Select("SELECT dress_id FROM user_dress WHERE user_id = #{userId} AND status = 1 AND is_using = 1")
    List<Integer> selectUsingDressIds(@Param("userId") Long userId);

    /**
     * 关联查询用户已拥有的装扮及配置信息（支持按类型过滤）
     * @param userId 用户ID
     * @param type 装扮类型（可为null，null时不过滤）
     */
    @Select("SELECT " +
            "    ud.id AS userDressId, " +
            "    ud.dress_id AS dressId, " +
            "    ud.is_using AS isUsing, " +
            "    ud.expire_time AS expireTime, " +
            "    ud.status, " +
            "    dc.name, " +
            "    dc.url, " +
            "    dc.type " +
            "FROM " +
            "    user_dress ud " +
            "INNER JOIN " +
            "    dress_config dc ON ud.dress_id = dc.id " +  // 关联装扮配置
            "WHERE " +
            "    ud.user_id = #{userId} " +
            "    AND ud.status = 1 AND dc.type = #{type}")  // 动态过滤类型
    List<UserDressJoinVO> selectUserDressWithConfig(
            @Param("userId") Long userId,
            @Param("type") String type
    );
}
