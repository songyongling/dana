package com.dana.live.service.impl;

import com.dana.live.common.AliyunSmsClient;
import com.dana.live.entity.SmsCode;
import com.dana.live.mapper.SmsCodeMapper;
import com.dana.live.service.SmsService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.Optional;
import java.util.Random;

@Service
public class SmsServiceImpl implements SmsService {

    private static final Logger logger = LoggerFactory.getLogger(SmsServiceImpl.class);

    @Autowired
    private SmsCodeMapper smsCodeMapper;

    @Value("${sms.expire.minutes}")
    private int expireMinutes;

    @Value("${env}")
    private String env;

    @Autowired
    private AliyunSmsClient aliyunSmsClient;

    @Override
    public void sendSmsCode(String phone) {
        // 生成6位随机验证码
        Random random = new Random();
        String code = "123456";
        if ("prod".equals(env)) {
            code = String.format("%06d", random.nextInt(999999));
        }

        // 计算过期时间
        Date expireTime = new Date(System.currentTimeMillis() + expireMinutes * 60 * 1000);

        // 查询是否已存在该手机号的验证码记录
        Optional<SmsCode> existingCodeOptional = smsCodeMapper.findByPhone(phone);

        if (existingCodeOptional.isPresent()) {
            // 如果存在，则更新现有记录
            SmsCode existingCode = existingCodeOptional.get();
            existingCode.setCode(code);
            existingCode.setExpireTime(expireTime);
            smsCodeMapper.updateById(existingCode);
        } else {
            // 如果不存在，则创建新记录
            SmsCode newCode = new SmsCode();
            newCode.setPhone(phone);
            newCode.setCode(code);
            newCode.setExpireTime(expireTime);
            smsCodeMapper.insert(newCode);
        }
        // 4. 调用阿里云API发送短信
        try {
            if ("prod".equals(env)) {
                aliyunSmsClient.sendVerificationCode(phone, code);
            } else {
                logger.info("测试环境，不发送短信");
            }
        } catch (Exception e) {
            // 发送失败时可删除数据库中的验证码（可选）
            try {
                int rows = smsCodeMapper.deleteByPhone(phone);
                if (rows > 0) {
                    logger.info("成功删除手机号 {} 的验证码记录", phone);
                } else {
                    logger.warn("未找到手机号 {} 的验证码记录", phone);
                }
            } catch (Exception e1) {
                logger.error("删除验证码记录失败，手机号：{}，错误：{}", phone, e1.getMessage());
                // 可根据业务需求选择是否抛出异常
                // throw new RuntimeException("删除验证码失败", e);
            }
            throw new RuntimeException("短信发送失败：" + e.getMessage());
        }
    }
}