package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.GiftExhibition;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface GiftExhibitionMapper extends BaseMapper<GiftExhibition> {
    @Select("SELECT * FROM gift_exhibition WHERE status = 1")
    List<GiftExhibition> selectActiveExhibitions();
}
