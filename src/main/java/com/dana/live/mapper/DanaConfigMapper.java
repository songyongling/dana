package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.DanaConfig;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface DanaConfigMapper extends BaseMapper<DanaConfig> {
    @Select("SELECT * FROM dana_config LIMIT 1")
    DanaConfig getConfig();
}
