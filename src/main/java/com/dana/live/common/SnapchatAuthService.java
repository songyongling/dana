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
import java.util.HashMap;
import java.util.Map;

/**
 * Snapchat 登录认证服务
 */
@Component
public class SnapchatAuthService {
    private static final Logger logger = LoggerFactory.getLogger(SnapchatAuthService.class);

    private final RestTemplate restTemplate = new RestTemplate();
    private final ObjectMapper objectMapper = new ObjectMapper();
    
    @Value("${snapchat.client.id:}")
    private String clientId;
    
    @Value("${snapchat.client.secret:}")
    private String clientSecret;
    
    @Value("${snapchat.redirect.uri:}")
    private String redirectUri;
    
    /**
     * 生成Snapchat登录授权URL
     * @param state 状态参数
     * @return 授权URL
     */
    public String createAuthorizationUrl(String state) {
        return String.format(
                "https://accounts.snapchat.com/accounts/oauth2/auth" +
                "?client_id=%s" +
                "&response_type=code" +
                "&scope=profile" +
                "&redirect_uri=%s" +
                "&state=%s",
                clientId, redirectUri, state);
    }
    
    /**
     * 使用授权码获取用户信息
     * @param code 授权码
     * @return 用户信息
     */
    public Map<String, String> getUserInfoByCode(String code) {
        try {
            // 1. 用授权码交换访问令牌
            Map<String, Object> tokenResponse = exchangeCodeForToken(code);
            String accessToken = (String) tokenResponse.get("access_token");
            
            // 2. 使用访问令牌获取用户信息
            return getUserInfo(accessToken);
        } catch (Exception e) {
            logger.error("获取Snapchat用户信息失败: {}", e.getMessage(), e);
            throw new RuntimeException("获取Snapchat用户信息失败", e);
        }
    }
    
    /**
     * 使用授权码交换访问令牌
     * @param code 授权码
     * @return 包含访问令牌的响应
     */
    private Map<String, Object> exchangeCodeForToken(String code) throws IOException {
        // 准备请求头
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_FORM_URLENCODED);
        
        // 准备请求体
        MultiValueMap<String, String> map = new LinkedMultiValueMap<>();
        map.add("client_id", clientId);
        map.add("client_secret", clientSecret);
        map.add("code", code);
        map.add("grant_type", "authorization_code");
        map.add("redirect_uri", redirectUri);
        
        // 发送请求
        HttpEntity<MultiValueMap<String, String>> request = new HttpEntity<>(map, headers);
        ResponseEntity<String> response = restTemplate.postForEntity(
                "https://accounts.snapchat.com/accounts/oauth2/token", 
                request, 
                String.class);
        
        // 解析响应
        return objectMapper.readValue(response.getBody(), new TypeReference<Map<String, Object>>() {});
    }
    
    /**
     * 使用访问令牌获取用户信息
     * @param accessToken 访问令牌
     * @return 用户信息的JSON字符串
     */
    private Map<String, String> getUserInfo(String accessToken) throws IOException {
        // 准备请求头
        HttpHeaders headers = new HttpHeaders();
        headers.setBearerAuth(accessToken);
        
        // 发送请求
        HttpEntity<String> entity = new HttpEntity<>(headers);
        ResponseEntity<String> response = restTemplate.getForEntity(
                "https://kit.snapchat.com/v1/me", 
                String.class, 
                entity);
        
        // 解析响应
        Map<String, Object> responseMap = objectMapper.readValue(response.getBody(), new TypeReference<Map<String, Object>>() {});
        Map<String, Object> data = (Map<String, Object>) responseMap.get("data");
        Map<String, Object> me = (Map<String, Object>) data.get("me");
        
        // 构建用户信息
        Map<String, String> userInfo = new HashMap<>();
        userInfo.put("id", (String) me.get("externalId"));
        userInfo.put("displayName", (String) me.get("displayName"));
        
        return userInfo;
    }
}
