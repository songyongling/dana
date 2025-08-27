package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.Greeting;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface GreetingMapper extends BaseMapper<Greeting> {
    /**
     * 分页查询某个接收者收到的打招呼记录
     */
    @Select(
            "SELECT * FROM greeting WHERE receiver_id = #{receiverId} ORDER BY create_time DESC LIMIT #{offset}, #{pageSize}"
    )
    List<Greeting> selectByReceiverId(
            @Param("receiverId") Long receiverId,
            @Param("pageSize") Integer pageSize,
            @Param("offset") Integer offset
    );

    /**
     * 查询某个接收者未读打招呼消息数量
     */
    @Select(
            "SELECT COUNT(*) FROM greeting WHERE receiver_id = #{receiverId} AND status = 0"
    )
    int countUnreadByReceiverId(@Param("receiverId") Long receiverId);
}