package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.Gift;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface GiftMapper extends BaseMapper<Gift> {
    // 继承BaseMapper提供的基础方法（无需额外定义）
}