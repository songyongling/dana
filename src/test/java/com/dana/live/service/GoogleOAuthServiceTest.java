package com.dana.live.service;

import com.dana.live.common.GoogleOAuthService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import static org.junit.jupiter.api.Assertions.assertTrue;

@SpringBootTest
class GoogleOAuthServiceTest {
    @Autowired
    private GoogleOAuthService googleOAuthService;

    @Test
    void testCreateAuthorizationUrl_real() {
        String state = "testState123";
        String url = googleOAuthService.createAuthorizationUrl(state);
        System.out.println("Google OAuth URL: " + url);
        assertTrue(url.contains("client_id="));
        assertTrue(url.contains("redirect_uri="));
        assertTrue(url.contains("state=testState123"));
    }
}