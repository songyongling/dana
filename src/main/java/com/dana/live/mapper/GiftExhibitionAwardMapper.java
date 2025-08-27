package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.GiftExhibitionAward;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface GiftExhibitionAwardMapper extends BaseMapper<GiftExhibitionAward> {
    @Select("SELECT * FROM gift_exhibition_award WHERE exhibition_id = #{exhibitionId}")
    List<GiftExhibitionAward> selectByExhibitionId(Integer exhibitionId);
}
