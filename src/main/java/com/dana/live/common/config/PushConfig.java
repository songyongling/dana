package com.dana.live.common.config;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;
import lombok.Data;
/**
 * 推送服务配置
 */
@Configuration
@ConfigurationProperties(prefix = "push")
@Data
public class PushConfig {

    /**
     * 推送平台类型（1-腾讯信鸽，2-极光，3-华为，4-小米）
     */
    private Integer platformType;

    /**
     * 访问ID
     */
    private Long accessId;

    /**
     * 密钥
     */
    private String secretKey;

    /**
     * 应用包名
     */
    private String packageName;

    // getters and setters
}