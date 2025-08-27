package com.dana.live.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.dana.live.entity.RedEnvelope;
import com.dana.live.entity.RedEnvelopeReceive;

import java.math.BigDecimal;

public interface RedEnvelopeService extends IService<RedEnvelope> {

    /**
     * 发送单个红包
     * @param senderId 发送者ID
     * @param amount 红包金额
     * @param quantity 红包个数
     * @param type 红包类型
     * @return 红包ID
     */
    String sendRedEnvelope(Long senderId, BigDecimal amount, Integer quantity, Integer type);

    /**
     * 领取单个红包
     * @param envelopeId 红包ID
     * @param receiverId 领取者ID
     * @return 领取结果
     */
    RedEnvelopeReceive receiveRedEnvelope(String envelopeId, Long receiverId);
}
