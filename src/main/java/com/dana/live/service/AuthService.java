package com.dana.live.service;

import com.dana.live.payload.request.LoginRequest;
import com.dana.live.payload.response.JwtResponse;

public interface AuthService {

    JwtResponse signin(LoginRequest loginRequest);

    boolean existsByUsername(String username);

    boolean existsByEmail(String email);

    JwtResponse smsLogin(String phone, String code);

    JwtResponse googleAuth(String code);
}