package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.GuildMember;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface GuildMemberMapper extends BaseMapper<GuildMember> {
    /**
     * 查询用户当前所属的有效公会（状态正常）
     */
    @Select("SELECT * FROM guild_member WHERE user_id = #{userId} AND status = 1 LIMIT 1")
    GuildMember selectValidMemberByUserId(@Param("userId") String userId);
}
