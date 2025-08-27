package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.payload.request.LoginRequest;
import com.dana.live.payload.request.SignupRequest;
import com.dana.live.payload.request.SmsLoginRequest;
import com.dana.live.payload.request.SmsRequest;
import com.dana.live.payload.response.JwtResponse;
import com.dana.live.service.AuthService;
import com.dana.live.service.SmsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.validation.Valid;

@RestController
@RequestMapping("/v1/account/session")
@CrossOrigin(origins = "*", maxAge = 3600)
public class AuthController {

    @Autowired
    private AuthService authService;

    @Autowired
    private SmsService smsService;

    /**
     * 用户名密码登陆
     *
     * @param loginRequest
     * @return
     */
    @PostMapping("/pwd/captcha/login")
    public Result<?> authenticateUser(@Valid @RequestBody LoginRequest loginRequest) {
        JwtResponse jwtResponse = authService.signin(loginRequest);
        return Result.success(jwtResponse);
    }

    /**
     * 注册
     *
     * @param signUpRequest
     * @return
     */
    @PostMapping("/signup")
    public Result<?> registerUser(@Valid @RequestBody SignupRequest signUpRequest) {
        if (authService.existsByUsername(signUpRequest.getUsername())) {
            return Result.error("Error: Username is already taken!");
        }

        if (authService.existsByEmail(signUpRequest.getEmail())) {
            return Result.error("Error: Email is already in use!");
        }
        return Result.success();
    }

    /**
     * 发送验证码
     *
     * @param smsRequest
     * @return
     */
    @PostMapping("/sms/captcha/send")
    public Result<?> sendSmsCode(@Valid @RequestBody SmsRequest smsRequest) {
        smsService.sendSmsCode(smsRequest.getPhone());
        return Result.success("SMS code sent successfully!");
    }

    /**
     * 短信登录
     *
     * @param smsLoginRequest
     * @return
     */
    @PostMapping("/sms/captcha/login")
    public Result<?> smsLogin(@Valid @RequestBody SmsLoginRequest smsLoginRequest) {
        JwtResponse jwtResponse = authService.smsLogin(smsLoginRequest.getPhone(), smsLoginRequest.getCode());
        return Result.success(jwtResponse);
    }

    /**
     * 谷歌登录
     *
     * @param code
     * @return
     */
    @GetMapping("/oauth/snapchat/login")
    public Result<?> googleAuth(@RequestParam String code) {
        JwtResponse jwtResponse = authService.googleAuth(code);
        return Result.success(jwtResponse);
    }
}