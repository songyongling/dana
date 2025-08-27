package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.dana.live.entity.RedEnvelope;
import com.dana.live.entity.RedEnvelopeReceive;
import com.dana.live.mapper.RedEnvelopeMapper;
import com.dana.live.mapper.RedEnvelopeReceiveMapper;
import com.dana.live.service.RedEnvelopeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.Date;
import java.util.Random;

@Service
public class RedEnvelopeServiceImpl extends ServiceImpl<RedEnvelopeMapper, RedEnvelope> implements RedEnvelopeService {

    @Autowired
    private RedEnvelopeMapper redEnvelopeMapper;

    @Autowired
    private RedEnvelopeReceiveMapper receiveMapper;

    private static final Random random = new Random();

    @Override
    @Transactional(rollbackFor = Exception.class)
    public String sendRedEnvelope(Long senderId, BigDecimal amount, Integer quantity, Integer type) {
        RedEnvelope envelope = new RedEnvelope();
        envelope.setSenderId(senderId);
        envelope.setAmount(amount);
        envelope.setQuantity(quantity);
        envelope.setRemainingAmount(amount);
        envelope.setRemainingQuantity(quantity);
        envelope.setType(type);
        envelope.setStatus(1);

        // 设置24小时过期
        Date expireTime = new Date(System.currentTimeMillis() + 24 * 60 * 60 * 1000);
        envelope.setExpireTime(expireTime);

        // 插入红包记录
        redEnvelopeMapper.insert(envelope);

        // 预生成红包明细
        if (type == 2) { // 拼手气红包
            generateLuckyRedEnvelopeRecords(envelope.getId(), amount, quantity);
        } else { // 普通红包
            generateNormalRedEnvelopeRecords(envelope.getId(), amount, quantity);
        }

        return String.valueOf(envelope.getId());
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public RedEnvelopeReceive receiveRedEnvelope(String envelopeId, Long receiverId) {
        Long id = Long.valueOf(envelopeId);

        // 检查用户是否已领取
        RedEnvelopeReceive existRecord = receiveMapper.selectOne(
                new QueryWrapper<RedEnvelopeReceive>()
                        .eq("envelope_id", id)
                        .eq("receiver_id", receiverId)
        );

        if (existRecord != null) {
            return existRecord;
        }

        // 获取红包信息
        RedEnvelope envelope = redEnvelopeMapper.selectById(id);

        if (envelope == null || envelope.getStatus() != 1) {
            throw new RuntimeException("红包不存在或已过期");
        }

        if (envelope.getRemainingQuantity() <= 0) {
            throw new RuntimeException("红包已领完");
        }

        BigDecimal amount;
        if (envelope.getType() == 1) { // 普通红包
            amount = envelope.getAmount().divide(BigDecimal.valueOf(envelope.getQuantity()), 2, RoundingMode.HALF_UP);
        } else { // 拼手气红包，从预分配的记录中获取
            RedEnvelopeReceive receiveRecord = receiveMapper.selectOne(
                    new QueryWrapper<RedEnvelopeReceive>()
                            .eq("envelope_id", id)
                            .eq("status", 1)
                            .last("LIMIT 1")
            );

            if (receiveRecord == null) {
                throw new RuntimeException("红包已领完");
            }

            amount = receiveRecord.getAmount();

            // 更新领取记录状态
            receiveRecord.setReceiverId(receiverId);
            receiveRecord.setReceiveTime(new Date());
            receiveRecord.setStatus(2);
            receiveMapper.updateById(receiveRecord);
        }

        // 更新红包主表
        int rows = redEnvelopeMapper.updateForReceive(id, amount);
        if (rows == 0) {
            throw new RuntimeException("红包领取失败，请重试");
        }

        // 如果是普通红包，创建领取记录
        if (envelope.getType() == 1) {
            RedEnvelopeReceive record = new RedEnvelopeReceive();
            record.setEnvelopeId(id);
            record.setReceiverId(receiverId);
            record.setAmount(amount);
            record.setReceiveTime(new Date());
            record.setStatus(2);
            receiveMapper.insert(record);
        }

        // 检查是否领完，更新状态
        if (envelope.getRemainingQuantity() - 1 == 0) {
            envelope.setStatus(2);
            redEnvelopeMapper.updateById(envelope);
        }

        return receiveMapper.selectOne(
                new QueryWrapper<RedEnvelopeReceive>()
                        .eq("envelope_id", id)
                        .eq("receiver_id", receiverId)
        );
    }

    // 生成普通红包记录
    private void generateNormalRedEnvelopeRecords(Long envelopeId, BigDecimal amount, Integer quantity) {
        BigDecimal perAmount = amount.divide(BigDecimal.valueOf(quantity), 2, RoundingMode.HALF_UP);

        for (int i = 0; i < quantity; i++) {
            RedEnvelopeReceive record = new RedEnvelopeReceive();
            record.setEnvelopeId(envelopeId);
            record.setAmount(perAmount);
            record.setStatus(1);
            receiveMapper.insert(record);
        }
    }

    // 生成拼手气红包记录(预分配金额)
    private void generateLuckyRedEnvelopeRecords(Long envelopeId, BigDecimal amount, Integer quantity) {
        BigDecimal remainAmount = amount;
        int remainQuantity = quantity;
        BigDecimal min = new BigDecimal("0.01");

        for (int i = 0; i < quantity - 1; i++) {
            // 计算最大可分配金额
            BigDecimal max = remainAmount.subtract(min.multiply(BigDecimal.valueOf(remainQuantity - 1)));
            // 随机分配金额
            double randomDouble = random.nextDouble();
            BigDecimal randomAmount = max.multiply(BigDecimal.valueOf(randomDouble));
            // 确保最小为0.01
            if (randomAmount.compareTo(min) < 0) {
                randomAmount = min;
            }
            // 保留两位小数
            randomAmount = randomAmount.setScale(2, RoundingMode.HALF_UP);

            RedEnvelopeReceive record = new RedEnvelopeReceive();
            record.setEnvelopeId(envelopeId);
            record.setAmount(randomAmount);
            record.setStatus(1);
            receiveMapper.insert(record);

            remainAmount = remainAmount.subtract(randomAmount);
            remainQuantity--;
        }

        // 最后一个红包拿剩余金额
        RedEnvelopeReceive record = new RedEnvelopeReceive();
        record.setEnvelopeId(envelopeId);
        record.setAmount(remainAmount);
        record.setStatus(1);
        receiveMapper.insert(record);
    }
}
