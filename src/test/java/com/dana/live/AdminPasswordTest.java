package com.dana.live;

import org.junit.jupiter.api.Test;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

/**
 * 管理员密码测试工具
 * Admin password test utility
 */
public class AdminPasswordTest {
    
    private final PasswordEncoder passwordEncoder = new BCryptPasswordEncoder();
    
    @Test
    public void testPasswordEncoding() {
        String plainPassword = "admin123";
        String storedHash = "$2a$10$Qm6l0htpAUS.vzR2PoBukuHpWYs.f1qUW0Nqrgzm.2ui4181rWN0e";
        
        System.out.println("=== 管理员密码测试 / Admin Password Test ===");
        System.out.println("Plain password: " + plainPassword);
        System.out.println("Stored hash: " + storedHash);
        
        // 测试密码匹配 / Test password matching
        boolean matches = passwordEncoder.matches(plainPassword, storedHash);
        System.out.println("Password matches: " + matches);
        
        // 生成新的密码哈希进行对比 / Generate new password hash for comparison
        String newHash = passwordEncoder.encode(plainPassword);
        System.out.println("New hash: " + newHash);
        
        // 验证新哈希也能匹配 / Verify new hash also matches
        boolean newMatches = passwordEncoder.matches(plainPassword, newHash);
        System.out.println("New hash matches: " + newMatches);
        
        // 测试错误密码 / Test wrong password
        boolean wrongMatches = passwordEncoder.matches("wrongpassword", storedHash);
        System.out.println("Wrong password matches: " + wrongMatches);
        
        System.out.println("=== 测试结果 / Test Results ===");
        System.out.println("✅ Original hash should match: " + (matches ? "PASS" : "FAIL"));
        System.out.println("✅ New hash should match: " + (newMatches ? "PASS" : "FAIL"));
        System.out.println("❌ Wrong password should NOT match: " + (!wrongMatches ? "PASS" : "FAIL"));
        
        // 断言测试结果 / Assert test results
        assert matches : "Original password should match stored hash";
        assert newMatches : "New hash should match original password";
        assert !wrongMatches : "Wrong password should not match";
        
        System.out.println("\n🎉 所有测试通过！/ All tests passed!");
    }
    
    /**
     * 生成管理员密码哈希的工具方法
     * Utility method to generate admin password hash
     */
    public static void main(String[] args) {
        PasswordEncoder encoder = new BCryptPasswordEncoder();
        String password = "admin123";
        String hash = encoder.encode(password);
        
        System.out.println("=== 密码哈希生成器 / Password Hash Generator ===");
        System.out.println("Plain password: " + password);
        System.out.println("Generated hash: " + hash);
        System.out.println("\nSQL 插入语句 / SQL Insert Statement:");
        System.out.println("INSERT INTO admin (username, password, email, real_name, role, status) VALUES ");
        System.out.println("('admin', '" + hash + "', 'admin@dana.live', 'System Administrator', 'SUPER_ADMIN', 1);");
        
        // 验证生成的哈希 / Verify generated hash
        boolean matches = encoder.matches(password, hash);
        System.out.println("\n验证结果 / Verification: " + (matches ? "✅ SUCCESS" : "❌ FAILED"));
    }
} 