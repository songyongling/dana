package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.Interaction;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface InteractionMapper extends BaseMapper<Interaction> {
    /**
     * 分页查询某个接收者收到的互动消息
     */
    @org.apache.ibatis.annotations.Select(
            "SELECT * FROM interaction WHERE receiver_id = #{receiverId} ORDER BY create_time DESC LIMIT #{offset}, #{pageSize}"
    )
    List<Interaction> selectByReceiverId(
            @Param("receiverId") Long receiverId,
            @Param("pageSize") Integer pageSize,
            @Param("offset") Integer offset
    );

    /**
     * 查询某个接收者收到的最新一条互动消息
     */
    @org.apache.ibatis.annotations.Select(
            "SELECT * FROM interaction WHERE receiver_id = #{receiverId} ORDER BY create_time DESC LIMIT 1"
    )
    Interaction selectLatestByReceiverId(@Param("receiverId") Long receiverId);

    /**
     * 查询某个接收者未读互动消息数量
     */
    @org.apache.ibatis.annotations.Select(
            "SELECT COUNT(*) FROM interaction WHERE receiver_id = #{receiverId} AND status = 0"
    )
    int countUnreadByReceiverId(@Param("receiverId") Long receiverId);
}