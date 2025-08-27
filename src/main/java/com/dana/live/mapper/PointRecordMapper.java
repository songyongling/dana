package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.PointRecord;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface PointRecordMapper extends BaseMapper<PointRecord> {
    // 继承BaseMapper的CRUD方法，无需额外定义
}
