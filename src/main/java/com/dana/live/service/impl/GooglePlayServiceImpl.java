package com.dana.live.service.impl;

import com.dana.live.service.GooglePlayService;
import com.google.auth.oauth2.GoogleCredentials;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.io.InputStream;
import java.util.Collections;
import java.util.Map;

@Service
@Slf4j
public class GooglePlayServiceImpl implements GooglePlayService {
    private static final String GOOGLE_PLAY_VERIFY_URL =
            "https://www.googleapis.com/androidpublisher/v3/applications/%s/purchases/products/%s/tokens/%s";
    private static final String APP_PACKAGE_NAME = "com.dana.live"; // 应用包名

    private static final String SERVICE_ACCOUNT_FILE = "/service-account.json";
    private static final String SCOPE = "https://www.googleapis.com/auth/androidpublisher";

    @Override
    public boolean verifyPurchase(String productId, String purchaseToken, String purchaseId) {
        try {
            // 1. 获取访问令牌（实际应缓存，避免频繁请求）
            String accessToken = getGooglePlayAccessToken();
            if (accessToken.isEmpty()) {
                log.error("Google Play access token is empty");
                return false;
            }

            // 2. 构建验证URL
            String verifyUrl = String.format(
                    GOOGLE_PLAY_VERIFY_URL,
                    APP_PACKAGE_NAME,
                    productId,
                    purchaseToken
            );

            // 3. 发送HTTP请求到Google Play API
            RestTemplate restTemplate = new RestTemplate();
            org.springframework.http.HttpHeaders headers = new org.springframework.http.HttpHeaders();
            headers.set("Authorization", "Bearer " + accessToken);
            HttpEntity<String> entity = new HttpEntity<>(headers);

            ResponseEntity<Map> response = restTemplate.exchange(
                    verifyUrl,
                    HttpMethod.GET,
                    entity,
                    Map.class
            );

            // 4. 解析响应
            if (response.getStatusCode() == HttpStatus.OK) {
                Map<String, Object> body = response.getBody();
                if (body != null && body.containsKey("purchaseState")) {
                    Object state = body.get("purchaseState");
                    // purchaseState == 0 表示已购买
                    if (state instanceof Number && ((Number) state).intValue() == 0) {
                        return true;
                    }
                }
            }
            log.warn("Google Play verify failed, response: {}", response);
            return false;
        } catch (Exception e) {
            log.error("验证Google Play购买失败", e);
            return false;
        }
    }

    // 获取Google Play API访问令牌
    private String getGooglePlayAccessToken() {
        try (InputStream in = getClass().getResourceAsStream(SERVICE_ACCOUNT_FILE)) {
            if (in == null) {
                log.error("Google service account file not found: {}", SERVICE_ACCOUNT_FILE);
                return "";
            }
            GoogleCredentials credentials = GoogleCredentials.fromStream(in)
                    .createScoped(Collections.singleton(SCOPE));
            credentials.refreshIfExpired();
            return credentials.getAccessToken().getTokenValue();
        } catch (Exception e) {
            log.error("Failed to get Google Play access token", e);
            return "";
        }
    }
}
