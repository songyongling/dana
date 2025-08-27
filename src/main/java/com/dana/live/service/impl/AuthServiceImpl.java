package com.dana.live.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.dana.live.entity.*;
import com.dana.live.mapper.*;
import com.dana.live.payload.request.LoginRequest;
import com.dana.live.payload.response.JwtResponse;
import com.dana.live.security.jwt.JwtUtils;
import com.dana.live.security.services.UserDetailsImpl;
import com.dana.live.service.AuthService;
import com.dana.live.service.ImService;
import com.google.api.client.googleapis.auth.oauth2.GoogleIdToken;
import com.google.api.client.googleapis.auth.oauth2.GoogleIdTokenVerifier;
import com.google.api.client.http.javanet.NetHttpTransport;
import com.google.api.client.json.jackson2.JacksonFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.io.IOException;
import java.security.GeneralSecurityException;
import java.util.Collections;
import java.util.Date;
import java.util.Optional;
import java.util.UUID;

@Service
public class AuthServiceImpl implements AuthService {

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private RoomMapper roomMapper;

    @Autowired
    private RoomUserMapper roomUserMapper;

    @Autowired
    private ImUserMapper imUserMapper;

    @Autowired
    private SmsCodeMapper smsCodeMapper;

    @Autowired
    private JwtUtils jwtUtils;

    @Value("${google.client.id}")
    private String googleClientId;
    @Autowired
    private ImService imService;

    @Override
    public JwtResponse signin(LoginRequest loginRequest) {
        User user = userMapper.findByPhone(loginRequest.getPhone()).orElseThrow(() -> new RuntimeException("User not found"));
        UserDetailsImpl userDetails = UserDetailsImpl.build(user);
        Authentication authentication = new UsernamePasswordAuthenticationToken(
                userDetails, null, Collections.emptyList());

        SecurityContextHolder.getContext().setAuthentication(authentication);
        String jwt = jwtUtils.generateJwtToken(authentication);

        return new JwtResponse(jwt,
                String.valueOf(userDetails.getId()),
                userDetails.getUsername(),
                userDetails.getEmail());
    }

    @Override
    public boolean existsByUsername(String username) {
        return userMapper.findByUsername(username).isPresent();
    }

    @Override
    public boolean existsByEmail(String email) {
        return userMapper.findByEmail(email).isPresent();
    }

    @Override
    @Transactional
    public JwtResponse smsLogin(String phone, String code) {
        // 验证短信验证码
        Optional<SmsCode> smsCodeOptional = smsCodeMapper.findByPhone(phone);
        if (!smsCodeOptional.isPresent()) {
            throw new RuntimeException("SMS code not found");
        }

        SmsCode smsCode = smsCodeOptional.get();
        if (!smsCode.getCode().equals(code)) {
            throw new RuntimeException("Invalid SMS code");
        }

        if (new Date().after(smsCode.getExpireTime())) {
            throw new RuntimeException("SMS code expired");
        }

        // 查找或创建用户
        User user = userMapper.findByPhone(phone)
                .orElseGet(() -> {
                    User newUser = new User();
                    newUser.setPhone(phone);
                    newUser.setUsername("phone_" + phone);
                    newUser.setStatus(1);
                    newUser.setCreateTime(new Date());
                    userMapper.insert(newUser);
                    return newUser;
                });

        insertImUser(user, user.getUsername());
        insertRoomAndUserRoom(user.getId());

        // 生成JWT
        UserDetailsImpl userDetails = UserDetailsImpl.build(user);
        Authentication authentication = new UsernamePasswordAuthenticationToken(
                userDetails, null, Collections.emptyList());

        SecurityContextHolder.getContext().setAuthentication(authentication);
        String jwt = jwtUtils.generateJwtToken(authentication);

        return new JwtResponse(jwt,
                String.valueOf(userDetails.getId()),
                userDetails.getUsername(),
                userDetails.getEmail());
    }

    @Override
    @Transactional
    public JwtResponse googleAuth(String code) {
        try {
            NetHttpTransport transport = new NetHttpTransport();
            JacksonFactory jsonFactory = new JacksonFactory();
            GoogleIdTokenVerifier verifier = new GoogleIdTokenVerifier.Builder(transport, jsonFactory)
                    .setAudience(Collections.singletonList(googleClientId))
                    .build();

            GoogleIdToken idToken = verifier.verify(code);
            if (idToken != null) {
                GoogleIdToken.Payload payload = idToken.getPayload();

                String googleId = payload.getSubject();
                String email = payload.getEmail();
                String name = (String) payload.get("name");
                String pictureUrl = (String) payload.get("picture");

                // 查找或创建用户
                User user = userMapper.findByGoogleId(googleId)
                        .orElseGet(() -> {
                            User newUser = new User();
                            newUser.setGoogleId(googleId);
                            newUser.setEmail(email);
                            newUser.setUsername(name);
                            newUser.setAvatar(pictureUrl);
                            newUser.setStatus(1);
                            newUser.setCreateTime(new Date());
                            userMapper.insert(newUser);
                            return newUser;
                        });

                insertImUser(user, user.getUsername());
                insertRoomAndUserRoom(user.getId());


                // 更新用户信息（如果有变化）
                boolean needsUpdate = false;
                if (!user.getEmail().equals(email)) {
                    user.setEmail(email);
                    needsUpdate = true;
                }
                if (!user.getUsername().equals(name)) {
                    user.setUsername(name);
                    needsUpdate = true;
                }
                if (!user.getAvatar().equals(pictureUrl)) {
                    user.setAvatar(pictureUrl);
                    needsUpdate = true;
                }

                if (needsUpdate) {
                    user.setUpdateTime(new Date());
                    userMapper.updateById(user);
                }

                // 生成JWT
                UserDetailsImpl userDetails = UserDetailsImpl.build(user);
                Authentication authentication = new UsernamePasswordAuthenticationToken(
                        userDetails, null, Collections.emptyList());

                SecurityContextHolder.getContext().setAuthentication(authentication);
                String jwt = jwtUtils.generateJwtToken(authentication);

                return new JwtResponse(jwt,
                        String.valueOf(userDetails.getId()),
                        userDetails.getUsername(),
                        userDetails.getEmail());
            } else {
                throw new RuntimeException("Invalid Google ID token");
            }
        } catch (GeneralSecurityException | IOException e) {
            throw new RuntimeException("Error verifying Google ID token", e);
        }
    }

    private void insertImUser(User user, String username) {
        imService.initImUser(user.getId(), username, user.getAvatar(), 0);
    }

    private void insertRoomAndUserRoom(Long userId) {
        String roomId = UUID.randomUUID().toString().replace("-", "");
        imService.initRoom(roomId, userId, "Public", roomId);
    }
}