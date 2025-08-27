package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.PublicChatSetting;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface PublicChatSettingMapper extends BaseMapper<PublicChatSetting> {
    @org.apache.ibatis.annotations.Select(
            "SELECT * FROM public_chat_setting WHERE user_id = #{userId} LIMIT 1"
    )
    PublicChatSetting selectByUserId(Long userId);
}