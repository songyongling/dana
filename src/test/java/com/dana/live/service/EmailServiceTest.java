package com.dana.live.service;

import com.dana.live.common.EmailService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
public class EmailServiceTest {

    @Autowired
    private EmailService emailService;

    @Test
    public void testEmailService() {
        //emailService.sendVerificationCode("zonggeu@gmail.com", "123456");
    }
}
