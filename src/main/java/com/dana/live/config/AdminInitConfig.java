package com.dana.live.config;

import com.dana.live.service.AdminService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

/**
 * Admin module initialization configuration
 */
@Slf4j
@Component
public class AdminInitConfig implements CommandLineRunner {
    
    @Autowired
    private AdminService adminService;
    
    @Override
    public void run(String... args) throws Exception {
        try {
            log.info("Initializing admin module...");
            adminService.initDefaultAdmin();
            log.info("Admin module initialization completed");
        } catch (Exception e) {
            log.error("Admin module initialization failed: {}", e.getMessage());
        }
    }
} 