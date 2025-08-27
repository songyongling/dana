package com.dana.live.filter;

import com.dana.live.security.jwt.JwtUtils;
import com.dana.live.security.jwt.JwtAdminUtils;
import com.dana.live.security.services.UserDetailsServiceImpl;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;  // 添加@Component注解
import org.springframework.util.StringUtils;
import org.springframework.web.filter.OncePerRequestFilter;

import java.util.Collections;

import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@Slf4j
@Component  // Ensure Spring management
public class JwtAuthenticationFilter extends OncePerRequestFilter {

    @Autowired
    private JwtUtils jwtUtils;

    @Autowired
    private JwtAdminUtils jwtAdminUtils;

    @Autowired
    private UserDetailsServiceImpl userDetailsService;

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain)
            throws ServletException, IOException {
        try {
            String path = request.getRequestURI();
            
            // Public endpoints, no authentication required
            if ("/api/callback".equals(path) || 
                "/api/v1/guild/zone/cfg/getAll".equals(path) ||
                "/api/v1/admin/login".equals(path) ||
                "/api/v1/admin/info".equals(path) ||
                path.startsWith("/api/v1/feedback/")) {
                filterChain.doFilter(request, response);
                return;
            }
            
            String jwt = parseJwt(request);
            if (jwt != null && jwtUtils.validateJwtToken(jwt)) {
                
                // Check if it's an admin API request
                if (path.startsWith("/api/v1/admin/")) {
                    handleAdminAuthentication(request, jwt);
                } else {
                    handleUserAuthentication(jwt, request);
                }
            }
        } catch (Exception e) {
            log.error("Cannot set user authentication: {}", e.getMessage());
        }

        filterChain.doFilter(request, response);
    }
    
    /**
     * Handle admin authentication
     */
    private void handleAdminAuthentication(HttpServletRequest request, String jwt) {
        try {
            // Verify if it's an admin token
            if (jwtAdminUtils.isAdminToken(jwt)) {
                String adminId = jwtAdminUtils.getAdminIdFromJwtToken(jwt);
                String role = jwtAdminUtils.getRoleFromJwtToken(jwt);
                
                // Create admin authentication object
                SimpleGrantedAuthority authority = new SimpleGrantedAuthority("ROLE_ADMIN");
                UsernamePasswordAuthenticationToken authentication = new UsernamePasswordAuthenticationToken(
                        adminId, null, Collections.singletonList(authority));
                authentication.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
                
                SecurityContextHolder.getContext().setAuthentication(authentication);
                log.debug("Admin authentication successful for ID: {}, Role: {}", adminId, role);
            } else {
                log.warn("Non-admin token used for admin API access");
            }
        } catch (Exception e) {
            log.error("Admin authentication failed: {}", e.getMessage());
        }
    }
    
    /**
     * Handle regular user authentication
     */
    private void handleUserAuthentication(String jwt, HttpServletRequest request) {
        try {
            // Ensure it's not an admin token
            if (!jwtAdminUtils.isAdminToken(jwt)) {
                String id = jwtUtils.getUserNameFromJwtToken(jwt);
                
                UserDetails userDetails = userDetailsService.loadUserByUsername(id);
                UsernamePasswordAuthenticationToken authentication = new UsernamePasswordAuthenticationToken(
                        userDetails, null, userDetails.getAuthorities());
                authentication.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
                SecurityContextHolder.getContext().setAuthentication(authentication);
                log.debug("User authentication successful for ID: {}", id);
            } else {
                log.warn("Admin token used for regular user API access");
            }
        } catch (Exception e) {
            log.error("User authentication failed: {}", e.getMessage());
        }
    }

    private String parseJwt(HttpServletRequest request) {
        String headerAuth = request.getHeader("Authorization");

        if (StringUtils.hasText(headerAuth) && headerAuth.startsWith("Bearer ")) {
            return headerAuth.substring(7);
        }

        return null;
    }
}