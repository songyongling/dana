package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.UserWealthLevel;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface UserWealthLevelMapper extends BaseMapper<UserWealthLevel> {
    @Select("SELECT * " +
            "FROM user_wealth_level " +
            "ORDER BY current_wealth DESC " +
            "LIMIT 3")
    List<UserWealthLevel> selectTop3WealthLevels();
}
