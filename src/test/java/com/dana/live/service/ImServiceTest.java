package com.dana.live.service;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
public class ImServiceTest {

    @Autowired
    private ImService imService;

    @Value("${tencent.im.sdkAppId}")
    private String sdkAppId;

    @Value("${tencent.im.secretKey}")
    private String secretKey;

    @Test
    public void testImGroup() {
        imService.initImUser(1001L, "test", "https://img.dana.live/1001.jpg", 1);
    }
}
