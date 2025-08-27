package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.User;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.util.Optional;

@Mapper
public interface UserMapper extends BaseMapper<User> {
    @Select("SELECT * FROM user WHERE username = #{username} LIMIT 1")
    Optional<User> findByUsername(@Param("username") String username);

    @Select("SELECT * FROM user WHERE email = #{email} LIMIT 1")
    Optional<User> findByEmail(@Param("email") String email);

    @Select("SELECT * FROM user WHERE phone = #{phone} LIMIT 1")
    Optional<User> findByPhone(@Param("phone") String phone);

    @Select("SELECT * FROM user WHERE google_id = #{googleId} LIMIT 1")
    Optional<User> findByGoogleId(@Param("googleId") String googleId);

    /**
     * 更新用户关注数
     */
    @Update("UPDATE user SET follow_count = #{count} WHERE id = #{userId}")
    int updateFollowCount(@Param("userId") String userId, @Param("count") Long count);

    /**
     * 更新用户粉丝数
     */
    @Update("UPDATE user SET follower_count = #{count} WHERE id = #{userId}")
    int updateFollowerCount(@Param("userId") String userId, @Param("count") Long count);

    @Select("SELECT * FROM user " +
            "WHERE username = #{account} " +
            "   OR phone = #{account} " +
            "   OR email = #{account} " +
            "LIMIT 1")
    User findByAccount(@Param("account") String account);
}