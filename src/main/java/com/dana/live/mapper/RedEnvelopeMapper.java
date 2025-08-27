package com.dana.live.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dana.live.entity.RedEnvelope;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Update;

import java.math.BigDecimal;

@Mapper
public interface RedEnvelopeMapper extends BaseMapper<RedEnvelope> {

    @Update("UPDATE red_envelope " +
            "SET remaining_amount = remaining_amount - #{amount}, " +
            "remaining_quantity = remaining_quantity - 1 " +
            "WHERE id = #{id} AND remaining_quantity > 0 " +
            "AND remaining_amount >= #{amount} AND status = 1")
    int updateForReceive(@Param("id") Long id, @Param("amount") BigDecimal amount);
}
