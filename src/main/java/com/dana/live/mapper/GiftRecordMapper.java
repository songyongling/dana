package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.dto.GiftWallDTO;
import com.dana.live.entity.GiftRecord;
import com.dana.live.vo.GiftStatisticVO;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;
import java.util.Map;

@Mapper
public interface GiftRecordMapper extends BaseMapper<GiftRecord> {
    /**
     * 按礼物ID分组统计用户收到的礼物（总数、最近赠送时间等）
     * 这里只能用固定排序（如按时间倒序），如需动态排序建议用XML
     */
    @Select("SELECT " +
            "gr.gift_id AS giftId, " +
            "SUM(gr.count) AS totalCount, " +
            "MAX(gr.create_time) AS latestSendTime, " +
            "MAX(gr.sender_id) AS latestSenderId " +
            "FROM gift_record gr " +
            "WHERE gr.receiver_id = #{userId} AND gr.status = 1 " +
            "GROUP BY gr.gift_id " +
            "ORDER BY MAX(gr.create_time) DESC " +
            "LIMIT #{offset}, #{limit}")
    List<GiftStatisticVO> statisticByReceiver(
            @Param("userId") String userId,
            @Param("offset") Integer offset,
            @Param("limit") Integer limit,
            @Param("sortType") String sortType // 该参数在注解SQL中不会用到
    );

    /**
     * 统计分组总数（用于分页）
     */
    @Select("SELECT COUNT(DISTINCT gift_id) " +
            "FROM gift_record " +
            "WHERE receiver_id = #{userId} AND status = 1")
    Long countStatisticByReceiver(@Param("userId") String userId);

    /**
     * 查询某礼物赠送数量最多的前N名用户
     */
    @Select("SELECT " +
            "gr.sender_id AS userId, " +
            "u.username AS username, " +
            "u.avatar AS avatar, " +
            "SUM(gr.count) AS sendCount " +
            "FROM gift_record gr " +
            "LEFT JOIN user u ON gr.sender_id = u.id " +
            "WHERE gr.receiver_id = #{userId} AND gr.gift_id = #{giftId} AND gr.status = 1 " +
            "GROUP BY gr.sender_id " +
            "ORDER BY SUM(gr.count) DESC " +
            "LIMIT #{topN}")
    List<GiftWallDTO.SenderInfo> selectTopSenders(
            @Param("userId") String userId,
            @Param("giftId") String giftId,
            @Param("topN") Integer topN
    );

    @Select("SELECT receiver_id, SUM(total_cost) AS total " +
            "FROM gift_record " +
            "GROUP BY receiver_id " +
            "ORDER BY total DESC " +
            "LIMIT 3")
    List<Map<String, Object>> getTop3RoomRanking();

    @Select("SELECT receiver_id, SUM(total_cost) AS total " +
            "FROM (" +
            "    SELECT gr.* " +
            "    FROM gift_record gr " +
            "    LEFT JOIN room r ON gr.receiver_id = CAST(r.user_id AS CHAR) " +
            "    WHERE r.status = 1 and gr.create_time > r.start_time" +
            ") a " +
            "GROUP BY receiver_id " +
            "ORDER BY total DESC " +
            "LIMIT 3")
    List<Map<String, Object>> getTop3ReceiverRoomRanking();

    /**
     * 统计用户送出的礼物总数
     * @param uid 用户ID
     * @return 送出的礼物总数，无记录时返回0
     */
    @Select("SELECT IFNULL(SUM(`count`), 0) FROM gift_record WHERE sender_id = #{uid}")
    int selectSendGiftTotal(@Param("uid") String uid);

    /**
     * 统计用户收到的礼物总数
     * @param uid 用户ID
     * @return 收到的礼物总数，无记录时返回0
     */
    @Select("SELECT IFNULL(SUM(`count`), 0) FROM gift_record WHERE receiver_id = #{uid}")
    int selectReceivedGiftTotal(@Param("uid") String uid);
}