package com.dana.live.common;

import org.junit.jupiter.api.Disabled;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
public class AliyunSmsClientTest {

    @Autowired
    private AliyunSmsClient aliyunSmsClient;

    @Test
    @Disabled
    public void testSendVerificationCode() throws Exception {
        // 请将手机号替换为你自己的真实手机号，避免骚扰他人
        String phone = ""; // TODO: 替换为你的测试手机号
        String code = "123456";
        aliyunSmsClient.sendVerificationCode(phone, code);
        // 如果没有异常，说明发送成功
    }
} 