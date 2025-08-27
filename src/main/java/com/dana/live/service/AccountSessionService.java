package com.dana.live.service;

import com.dana.live.common.Result;
import com.dana.live.response.OpenAppResponse;

import java.util.Map;

public interface AccountSessionService {
    Result<String> sendSmsCaptcha(String phone, String type, String deviceId);

    String loginByPassword(String phone, String password, String deviceId);

    Map<String, String> smsLogin(String phone, String code, String deviceId);

    Result<String> pwdUpdateLogin(String phone, String changePasswordToken, String password, String deviceId);

    Result<String> pwdUpdate(String phone, String code, String password, String deviceId);

    Result<Boolean> sendEmailCaptcha(String email);

    String loginByEmail(String email, String code);

    String googleAppRequest(String state);

    String googleAppLogin(String state, String code);

    String googleWebLogin(String json, String code);

    String appleAppRequest(String state);

    String appleAppLogin(String state, String code);

    String snapchatRequest(String state);

    String snapchatLogin(String state, String code);

    void logout();

    OpenAppResponse openApp();
}
