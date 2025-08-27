package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.UserRelationship;
import com.dana.live.vo.UserRelationVO;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface UserRelationshipMapper extends BaseMapper<UserRelationship> {

    /**
     * 查询用户关注列表
     */
    @Select("SELECT u.*, r.create_time AS follow_time " +
            "FROM user u " +
            "JOIN user_relationship r ON u.id = r.target_user_id " +
            "WHERE r.user_id = #{userId} " +
            "  AND r.type = 1 " +
            "  AND r.status = 1 " +
            "ORDER BY r.create_time DESC " +
            "LIMIT #{offset}, #{size}")
    List<UserRelationVO> selectFollowingList(
            @Param("userId") String userId,
            @Param("offset") long offset,
            @Param("size") long size);

    /**
     * 统计用户关注数
     */
    @Select("SELECT COUNT(1) FROM user_relationship " +
            "WHERE user_id = #{userId} " +
            "  AND type = 1 " +
            "  AND status = 1")
    long countFollowing(@Param("userId") String userId);

    /**
     * 查询用户粉丝列表
     */
    @Select("SELECT u.*, r.create_time AS follow_time " +
            "FROM user u " +
            "JOIN user_relationship r ON u.id = r.user_id " +
            "WHERE r.target_user_id = #{userId} " +
            "  AND r.type = 1 " +
            "  AND r.status = 1 " +
            "ORDER BY r.create_time DESC " +
            "LIMIT #{offset}, #{size}")
    List<UserRelationVO> selectFollowerList(
            @Param("userId") String userId,
            @Param("offset") long offset,
            @Param("size") long size);

    /**
     * 统计用户粉丝数
     */
    @Select("SELECT COUNT(1) FROM user_relationship " +
            "WHERE target_user_id = #{userId} " +
            "  AND type = 1 " +
            "  AND status = 1")
    long countFollower(@Param("userId") String userId);

    /**
     * 查询用户互相关注列表
     */
    @Select("SELECT u.*, r1.create_time AS follow_time " +
            "FROM user u " +
            "JOIN user_relationship r1 ON u.id = r1.target_user_id " +
            "JOIN user_relationship r2 ON u.id = r2.user_id " +
            "WHERE r1.user_id = #{userId} " +
            "  AND r2.target_user_id = #{userId} " +
            "  AND r1.type = 1 " +
            "  AND r2.type = 1 " +
            "  AND r1.status = 1 " +
            "  AND r2.status = 1 " +
            "ORDER BY r1.create_time DESC " +
            "LIMIT #{offset}, #{size}")
    List<UserRelationVO> selectMutualList(
            @Param("userId") String userId,
            @Param("offset") long offset,
            @Param("size") long size);

    /**
     * 统计用户互相关注数
     */
    @Select("SELECT COUNT(1) " +
            "FROM user_relationship r1 " +
            "JOIN user_relationship r2 ON r1.target_user_id = r2.user_id " +
            "WHERE r1.user_id = #{userId} " +
            "  AND r2.target_user_id = #{userId} " +
            "  AND r1.type = 1 " +
            "  AND r2.type = 1 " +
            "  AND r1.status = 1 " +
            "  AND r2.status = 1")
    long countMutual(@Param("userId") String userId);

    /**
     * 查询用户关系榜（基于亲密度）
     * @param userId 用户ID
     * @param limit 数量限制
     * @return 关系榜列表
     */
    @Select("SELECT " +
            "u.id AS userId, " +
            "u.username, " +
            "u.avatar, " +
            "u.sex AS gender, " +
            "r.intimacy " +
            "FROM user u " +
            "JOIN user_relationship r ON u.id = r.target_user_id " +
            "WHERE r.user_id = #{userId} " +
            "  AND r.status = 1 " +
            "ORDER BY r.intimacy DESC " +
            "LIMIT #{limit}")
    List<UserRelationVO> selectRelationshipRank(@Param("userId") String userId, @Param("limit") Integer limit);

    /**
     * 查询所有有效关系
     */
    @Select("SELECT * FROM user_relationship WHERE status = 1")
    List<UserRelationship> selectAllActiveRelationships();

    /**
     * 统计两个用户的共同好友数量
     */
    @Select("SELECT COUNT(*) " +
            "FROM user_relationship ur1 " +
            "JOIN user_relationship ur2 ON ur1.target_user_id = ur2.target_user_id " +
            "WHERE ur1.user_id = #{userId} " +
            "  AND ur2.user_id = #{targetUserId} " +
            "  AND ur1.type = 1 AND ur2.type = 1 " +
            "  AND ur1.status = 1 AND ur2.status = 1")
    Integer countCommonFriends(@Param("userId") String userId, @Param("targetUserId") String targetUserId);

    /**
     * 判断userId是否关注了targetUserId
     */
    @Select("SELECT COUNT(1) > 0 " +
            "FROM user_relationship " +
            "WHERE user_id = #{userId} " +
            "  AND target_user_id = #{targetUserId} " +
            "  AND type = 1 " +
            "  AND status = 1")
    boolean isFollow(Long userId, Long targetUserId);
}
