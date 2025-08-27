package com.dana.live.config;

import com.dana.live.common.SnowflakeIdGenerator;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class AppConfig {
    
    @Value("${app.snowflake.worker-id:1}")
    private long workerId;
    
    @Value("${app.snowflake.datacenter-id:1}")
    private long dataCenterId;
    
    @Bean
    public SnowflakeIdGenerator snowflakeIdGenerator() {
        return new SnowflakeIdGenerator(workerId, dataCenterId);
    }
} 