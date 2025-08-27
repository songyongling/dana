package com.dana.live.common;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.util.LinkedMultiValueMap;
import org.springframework.util.MultiValueMap;
import org.springframework.web.client.RestTemplate;

import java.io.IOException;
import java.util.Base64;
import java.util.HashMap;
import java.util.Map;

/**
 * Apple Sign In 服务
 */
@Component
public class AppleSignInService {
    private static final Logger logger = LoggerFactory.getLogger(AppleSignInService.class);

    private final RestTemplate restTemplate = new RestTemplate();
    private final ObjectMapper objectMapper = new ObjectMapper();
    
    @Value("${apple.app.id:com.dana.live}")
    private String appleAppId;
    
    @Value("${apple.app.shared.secret}")
    private String appleSharedSecret;
    
    @Value("${apple.redirect.uri:}")
    private String redirectUri;
    
    /**
     * 生成Apple Sign In认证URL
     * @param state 状态参数
     * @return 认证URL
     */
    public String createAuthorizationUrl(String state) {
        return String.format(
                "https://appleid.apple.com/auth/authorize" +
                "?client_id=%s" +
                "&response_type=code" +
                "&response_mode=form_post" +
                "&scope=name email" +
                "&redirect_uri=%s" +
                "&state=%s",
                appleAppId, redirectUri, state);
    }

    /**
     * 通过授权码获取Apple用户信息
     * @param code 授权码
     * @return 用户信息
     */
    public Map<String, String> getUserInfoByCode(String code) {
        try {
            // 1. 使用授权码换取ID令牌
            String idToken = exchangeCodeForToken(code);
            
            // 2. 解析ID令牌获取用户信息
            return parseIdToken(idToken);
            
        } catch (Exception e) {
            logger.error("获取Apple用户信息失败: {}", e.getMessage(), e);
            throw new RuntimeException("获取Apple用户信息失败", e);
        }
    }
    
    /**
     * 使用授权码交换令牌
     * @param code 授权码
     * @return ID令牌
     */
    private String exchangeCodeForToken(String code) throws IOException {
        // 准备请求头
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_FORM_URLENCODED);
        
        // 准备请求体
        MultiValueMap<String, String> map = new LinkedMultiValueMap<>();
        map.add("client_id", appleAppId);
        map.add("client_secret", appleSharedSecret); 
        map.add("code", code);
        map.add("grant_type", "authorization_code");
        map.add("redirect_uri", redirectUri);
        
        // 发送请求
        HttpEntity<MultiValueMap<String, String>> request = new HttpEntity<>(map, headers);
        ResponseEntity<String> response = restTemplate.postForEntity(
                "https://appleid.apple.com/auth/token", 
                request, 
                String.class);
        
        // 解析响应
        Map<String, Object> responseMap = objectMapper.readValue(response.getBody(), new TypeReference<Map<String, Object>>() {});
        return (String) responseMap.get("id_token");
    }
    
    /**
     * 解析ID令牌获取用户信息
     * @param idToken ID令牌
     * @return 用户信息
     */
    private Map<String, String> parseIdToken(String idToken) {
        try {
            // 解码JWT负载部分
            String[] parts = idToken.split("\\.");
            String payload = new String(Base64.getUrlDecoder().decode(parts[1]));
            
            // 解析JSON
            Map<String, Object> claims = objectMapper.readValue(payload, new TypeReference<Map<String, Object>>() {});
            
            // 构建用户信息
            Map<String, String> userInfo = new HashMap<>();
            userInfo.put("sub", (String) claims.get("sub")); // Apple用户ID
            userInfo.put("email", (String) claims.get("email"));
            userInfo.put("emailVerified", String.valueOf(claims.get("email_verified")));
            
            return userInfo;
        } catch (Exception e) {
            logger.error("解析Apple ID令牌失败: {}", e.getMessage(), e);
            throw new RuntimeException("解析Apple ID令牌失败", e);
        }
    }
}
