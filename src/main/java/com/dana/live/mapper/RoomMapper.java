package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.Room;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.util.List;
import java.util.Map;

@Mapper
public interface RoomMapper extends BaseMapper<Room> {

    /**
     * 查询推荐房间（按热度+在线人数排序）
     *
     * @param limit 推荐数量
     * @return 房间列表
     */
    @Select("SELECT * FROM room ORDER BY online_count DESC, hot_score DESC, create_time DESC LIMIT #{limit}")
    List<Room> selectRecommendRooms(@Param("limit") int limit);

    /**
     * 按用户兴趣标签推荐房间（个性化推荐）
     *
     * @param interestTags 兴趣标签（如["music","game"]）
     * @param limit        推荐数量
     * @return 房间列表
     */
    @Select("SELECT * FROM room WHERE tags && #{tags, typeHandler=org.apache.ibatis.type.ArrayTypeHandler} ORDER BY create_time DESC LIMIT #{limit}")
    List<Room> selectByInterest(@Param("tags") String[] interestTags, @Param("limit") int limit);

    /**
     * 获取热门房间列表
     */
    @Select("SELECT * FROM room ORDER BY online_count DESC, hot_score DESC, create_time DESC LIMIT #{pageSize} OFFSET #{offset}")
    List<Room> getHotRoomList(@Param("pageSize") Integer pageSize, @Param("offset") Integer offset);

    /**
     * 根据用户ID获取房间
     */
    @Select("SELECT r.* FROM room r INNER JOIN room_user ru ON r.id = ru.room_id WHERE ru.user_id = #{userId} AND r.user_id = #{userId} AND ru.is_online = 1 ORDER BY ru.enter_time DESC LIMIT 1")
    Room getByUserId(@Param("userId") Long userId);

    /**
     * 获取推荐房间列表
     */
    @Select("SELECT * FROM room ORDER BY online_count DESC, create_time DESC LIMIT #{pageSize} OFFSET #{offset}")
    List<Room> getRecommendRoomList(@Param("userId") Long userId, @Param("pageSize") Integer pageSize, @Param("offset") Integer offset);

    /**
     * 更新房间在线人数
     */
    @Update("UPDATE room SET online_count = #{count} WHERE id = #{roomId}")
    int updateOnlineCount(@Param("roomId") Long roomId, @Param("count") Integer count);
}