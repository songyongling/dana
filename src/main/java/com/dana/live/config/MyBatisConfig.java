package com.dana.live.config;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.context.annotation.Configuration;

@Configuration
@MapperScan("com.dana.live.mapper")
public class MyBatisConfig {
    // 可以在这里添加MyBatis的自定义配置
}