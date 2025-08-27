package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.Message;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.Date;
import java.util.List;

@Mapper
public interface MessageMapper extends BaseMapper<Message> {

    /**
     * 查询用户消息列表
     */
    @org.apache.ibatis.annotations.Select(
            "SELECT * FROM message WHERE receiver_id = #{userId} ORDER BY create_time DESC LIMIT #{offset}, #{limit}"
    )
    List<Message> selectUserMessages(
            @Param("userId") String userId,
            @Param("offset") Integer offset,
            @Param("limit") Integer limit
    );

    /**
     * 批量更新消息状态（注解不支持批量更新，建议用XML或@UpdateProvider实现。这里只能写单条更新示例）
     * 如需批量，建议用XML。
     */
    // @Update("UPDATE message SET status = #{status}, read_time = #{readTime} WHERE id = #{messageId}")
    // int updateStatus(@Param("messageId") String messageId, @Param("status") Integer status, @Param("readTime") Date readTime);

    /**
     * 统计用户未读消息数量
     */
    @org.apache.ibatis.annotations.Select(
            "SELECT COUNT(*) FROM message WHERE receiver_id = #{userId} AND status = 0"
    )
    int countUnreadMessages(@Param("userId") String userId);
}

