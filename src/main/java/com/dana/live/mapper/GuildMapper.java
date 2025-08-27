package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.Guild;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface GuildMapper extends BaseMapper<Guild> {
    // 继承BaseMapper的selectById等方法，无需额外定义
}