package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.QuickMessage;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface QuickMessageMapper extends BaseMapper<QuickMessage> {
    /**
     * 根据用户ID查询快捷消息列表
     */
    @org.apache.ibatis.annotations.Select(
            "SELECT * FROM quick_message WHERE user_id = #{userId} ORDER BY sort ASC"
    )
    List<QuickMessage> selectByUserId(@Param("userId") Long userId);

    /**
     * 获取用户最大排序值
     */
    @org.apache.ibatis.annotations.Select(
            "SELECT MAX(sort) FROM quick_message WHERE user_id = #{userId}"
    )
    Integer getMaxSortByUserId(@Param("userId") Long userId);

    @org.apache.ibatis.annotations.InsertProvider(type = QuickMessageSqlProvider.class, method = "batchInsert")
    int batchInsert(@Param("list") List<QuickMessage> messageList);
}