package com.dana.live.security.jwt;

import io.jsonwebtoken.*;
import io.jsonwebtoken.io.Decoders;
import io.jsonwebtoken.security.Keys;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import javax.crypto.SecretKey;
import java.util.Date;

/**
 * JWT utilities specifically for admin operations
 */
@Slf4j
@Component
public class JwtAdminUtils {
    
    private String secret = "WW2BEdzOPkZA5L6JKlre1YlYuvCUJdN3L+j4dIcPhUwr4CCX3QTI4PAtAdN0Rxj53JKGiacjq9m3Fc0rJVX+eA==";
    
    private int jwtExpirationMs = 86400000; // 24 hours
    
    private SecretKey secretKey;
    
    public JwtAdminUtils() {
        // Generate a secure key
        byte[] keyBytes = Decoders.BASE64.decode(secret);
        this.secretKey = Keys.hmacShaKeyFor(keyBytes);
    }
    
    /**
     * Generate JWT token for admin
     */
    public String generateAdminJwtToken(Long adminId, String username, String role) {
        return Jwts.builder()
                .setSubject(adminId.toString())
                .claim("username", username)
                .claim("role", role)
                .claim("type", "admin")  // Mark this as admin token
                .setIssuedAt(new Date())
                .setExpiration(new Date((new Date()).getTime() + jwtExpirationMs))
                .signWith(secretKey, SignatureAlgorithm.HS512)
                .compact();
    }
    
    /**
     * Get admin ID from JWT token
     */
    public String getAdminIdFromJwtToken(String token) {
        return Jwts.parserBuilder()
                .setSigningKey(secretKey)
                .build()
                .parseClaimsJws(token)
                .getBody()
                .getSubject();
    }
    
    /**
     * Get user role from JWT token
     */
    public String getRoleFromJwtToken(String token) {
        return Jwts.parserBuilder()
                .setSigningKey(secretKey)
                .build()
                .parseClaimsJws(token)
                .getBody()
                .get("role", String.class);
    }
    
    /**
     * Get username from JWT token
     */
    public String getUsernameFromJwtToken(String token) {
        return Jwts.parserBuilder()
                .setSigningKey(secretKey)
                .build()
                .parseClaimsJws(token)
                .getBody()
                .get("username", String.class);
    }
    
    /**
     * Check if token is admin token
     */
    public boolean isAdminToken(String token) {
        try {
            String type = Jwts.parserBuilder()
                    .setSigningKey(secretKey)
                    .build()
                    .parseClaimsJws(token)
                    .getBody()
                    .get("type", String.class);
            return "admin".equals(type);
        } catch (Exception e) {
            return false;
        }
    }
    
    /**
     * Validate JWT token
     */
    public boolean validateJwtToken(String authToken) {
        try {
            Jwts.parserBuilder().setSigningKey(secretKey).build().parseClaimsJws(authToken);
            return true;
        } catch (MalformedJwtException e) {
            log.error("Invalid JWT token: {}", e.getMessage());
        } catch (ExpiredJwtException e) {
            log.error("JWT token is expired: {}", e.getMessage());
        } catch (UnsupportedJwtException e) {
            log.error("JWT token is unsupported: {}", e.getMessage());
        } catch (IllegalArgumentException e) {
            log.error("JWT claims string is empty: {}", e.getMessage());
        }
        return false;
    }
} 