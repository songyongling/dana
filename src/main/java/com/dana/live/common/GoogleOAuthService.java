package com.dana.live.common;

import com.google.api.client.googleapis.auth.oauth2.GoogleAuthorizationCodeTokenRequest;
import com.google.api.client.googleapis.auth.oauth2.GoogleIdToken;
import com.google.api.client.googleapis.auth.oauth2.GoogleIdTokenVerifier;
import com.google.api.client.googleapis.auth.oauth2.GoogleTokenResponse;
import com.google.api.client.http.javanet.NetHttpTransport;
import com.google.api.client.json.jackson2.JacksonFactory;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.security.GeneralSecurityException;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/**
 * Google OAuth认证服务
 */
@Component
public class GoogleOAuthService {
    private static final Logger logger = LoggerFactory.getLogger(GoogleOAuthService.class);

    @Value("${google.client.id}")
    private String clientId;

    @Value("${google.client.secret:}")
    private String clientSecret;

    @Value("${google.redirect.uri:}")
    private String redirectUri;

    @Value("${google.token.uri:}")
    private String tokenUri;

    @Value("${google.auth.uri:}")
    private String authUri;

    /**
     * 生成Google OAuth认证URL
     *
     * @param state 状态参数，回调时会原样返回
     * @return 认证URL
     */
    public String createAuthorizationUrl(String state) {
        return String.format(
                "%s" +
                        "?client_id=%s" +
                        "&response_type=code" +
                        "&scope=profile" + "&email" +
                        "&redirect_uri=%s" +
                        "&state=%s",
                authUri, clientId, redirectUri, state);
    }

    /**
     * 使用授权码获取Google用户信息
     *
     * @param code Google返回的授权码
     * @return 包含用户ID、邮箱等信息的Map
     * @throws IOException 请求失败时抛出异常
     */
    public Map<String, String> getUserInfoByCode(String code) throws IOException {
        try {
            // 1. 使用授权码交换令牌
            GoogleTokenResponse tokenResponse = new GoogleAuthorizationCodeTokenRequest(
                    new NetHttpTransport(),
                    JacksonFactory.getDefaultInstance(),
                    tokenUri,
                    clientId,
                    clientSecret,
                    code,
                    redirectUri)
                    .execute();

            // 2. 获取ID令牌并验证
            String idToken = tokenResponse.getIdToken();
            GoogleIdToken.Payload payload = verifyIdToken(idToken);

            if (payload == null) {
                throw new IOException("无效的ID令牌");
            }

            // 3. 解析用户信息
            Map<String, String> userInfo = new HashMap<>();
            userInfo.put("userId", payload.getSubject()); // Google用户ID
            userInfo.put("email", payload.getEmail());
            userInfo.put("emailVerified", String.valueOf(payload.getEmailVerified()));
            userInfo.put("name", (String) payload.get("name"));
            userInfo.put("pictureUrl", (String) payload.get("picture"));
            userInfo.put("locale", (String) payload.get("locale"));
            userInfo.put("familyName", (String) payload.get("family_name"));
            userInfo.put("givenName", (String) payload.get("given_name"));

            return userInfo;

        } catch (Exception e) {
            logger.error("获取Google用户信息失败: {}", e.getMessage(), e);
            throw new IOException("获取Google用户信息失败", e);
        }
    }

    /**
     * 验证ID令牌
     *
     * @param idTokenString ID令牌字符串
     * @return 令牌负载，验证失败则返回null
     */
    private GoogleIdToken.Payload verifyIdToken(String idTokenString) {
        try {
            GoogleIdTokenVerifier verifier = new GoogleIdTokenVerifier.Builder(new NetHttpTransport(), JacksonFactory.getDefaultInstance())
                    .setAudience(Collections.singletonList(clientId))
                    .build();

            GoogleIdToken idToken = verifier.verify(idTokenString);
            if (idToken != null) {
                return idToken.getPayload();
            } else {
                logger.error("ID令牌验证失败");
                return null;
            }
        } catch (GeneralSecurityException | IOException e) {
            logger.error("验证ID令牌时出错: {}", e.getMessage(), e);
            return null;
        }
    }

    /**
     * 使用 accessToken 获取 Google 用户信息（客户端传递 accessToken 给服务端）
     *
     * @param accessToken Google OAuth access_token
     * @return 包含用户ID、邮箱等信息的Map
     * @throws IOException 请求失败时抛出异常
     */
    public Map<String, String> getUserInfoByAccessToken(String accessToken) throws IOException {
        return getUserInfoByCode(accessToken);
    }
}
