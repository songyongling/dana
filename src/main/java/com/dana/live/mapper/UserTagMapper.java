package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.UserTag;
import com.dana.live.vo.TagVO;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface UserTagMapper extends BaseMapper<UserTag> {
    /**
     * 查询用户已选择的标签ID列表
     */
    @Select("SELECT tag_id FROM user_tag WHERE user_id = #{userId} ORDER BY sort_order ASC")
    List<Integer> selectTagIdsByUserId(@Param("userId") Long userId);
}