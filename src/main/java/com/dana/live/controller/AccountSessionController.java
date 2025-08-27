package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.response.OpenAppResponse;
import com.dana.live.service.AccountSessionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/v1/account/session")
public class AccountSessionController {

    @Autowired
    private AccountSessionService accountSessionService;

    // 1. 发送手机验证码
    @PostMapping("/sms/captcha/send")
    public Result<String> sendSmsCaptcha(@RequestParam(value = "phone") String phone,
                                         @RequestParam(value = "type") String type,
                                         @RequestParam(value = "deviceId") String deviceId) {
        Result<String> result = accountSessionService.sendSmsCaptcha(phone, type, deviceId);
        return result;
    }

    // 2. 密码登录
    @PostMapping("/pwd/captcha/login")
    public Result<String> loginByPassword(@RequestParam(value = "phone") String phone,
                                          @RequestParam(value = "password") String password,
                                          @RequestParam(value = "deviceId") String deviceId) {
        String token = accountSessionService.loginByPassword(phone, password, deviceId);
        return Result.success(token);
    }

    // 3. 验证码登录
    @PostMapping("/sms/captcha/login")
    public Result<Map<String, String>> smsLogin(@RequestParam(value = "phone") String phone,
                                                @RequestParam(value = "code") String code,
                                                @RequestParam(value = "deviceId") String deviceId) {
        Map<String, String> map = accountSessionService.smsLogin(phone, code, deviceId);
        return Result.success(map);
    }

    // 4. 密码设置
    @PostMapping("/pwd/update/login")
    public Result<String> pwdUpdateLogin(@RequestParam(value = "phone") String phone,
                                         @RequestParam(value = "changePasswordToken") String changePasswordToken,
                                         @RequestParam(value = "password") String password,
                                         @RequestParam(value = "deviceId") String deviceId
    ) {
        Result<String> result = accountSessionService.pwdUpdateLogin(phone, changePasswordToken, password, deviceId);
        return result;
    }

    // 5. 忘记密码
    @PostMapping("/pwd/update")
    public Result<String> pwdUpdate(@RequestParam(value = "phone") String phone,
                                    @RequestParam(value = "code") String code,
                                    @RequestParam(value = "password") String password,
                                    @RequestParam(value = "deviceId") String deviceId) {
        Result<String> result = accountSessionService.pwdUpdate(phone, code, password, deviceId);
        return result;
    }

    // 6. 发送邮箱验证码
    @GetMapping("/captcha/emailapp/send")
    public Result<Boolean> sendEmailCaptcha(@RequestParam(value = "username") String username) {
        Result<Boolean> result = accountSessionService.sendEmailCaptcha(username);
        return result;
    }

    // 7. 邮箱验证码登录
    @PostMapping("/captcha/emailapp/login")
    public Result<String> loginByEmail(@RequestParam String email,
                                       @RequestParam String code) {
        String token = accountSessionService.loginByEmail(email, code);
        return Result.success(token);
    }

    // 8. Google App 请求
    @PostMapping("/oauth/googleapp/request")
    public Result<String> googleAppRequest(@RequestParam String state) {
        String url = accountSessionService.googleAppRequest(state);
        return Result.success(url);
    }

    // 9. Google App 登录
    @PostMapping("/oauth/googleapp/login")
    public Result<String> googleAppLogin(@RequestParam String state,
                                         @RequestParam String code) {
        String token = accountSessionService.googleAppLogin(state, code);
        return Result.success(token);
    }

    // 10. Google Web 登录
    @PostMapping("/oauth/googleweb/login")
    public Result<String> googleWebLogin(@RequestParam(name = "accessToken") String accessToken,
                                         @RequestParam(name = "randomCode") String randomCode) {
        String token = accountSessionService.googleWebLogin(accessToken, randomCode);
        return Result.success(token);
    }

    // 11. Apple App 请求
    @PostMapping("/oauth/appleapp/request")
    public Result<String> appleAppRequest(@RequestParam String state) {
        String url = accountSessionService.appleAppRequest(state);
        return Result.success(url);
    }

    // 12. Apple App 登录
    @PostMapping("/oauth/appleapp/login")
    public Result<String> appleAppLogin(@RequestParam String state,
                                        @RequestParam String code) {
        String token = accountSessionService.appleAppLogin(state, code);
        return Result.success(token);
    }

    // 13. Snapchat 请求
    @PostMapping("/oauth/snapchat/request")
    public Result<String> snapchatRequest(@RequestParam String state) {
        String url = accountSessionService.snapchatRequest(state);
        return Result.success(url);
    }

    // 14. Snapchat 登录
    @PostMapping("/oauth/snapchat/login")
    public Result<String> snapchatLogin(@RequestParam String state,
                                        @RequestParam String code) {
        String token = accountSessionService.snapchatLogin(state, code);
        return Result.success(token);
    }

    // 15. 退出登录
    @PostMapping("/logout")
    public Result<Boolean> logout() {
        accountSessionService.logout();
        return Result.success();
    }

    // 16. 打开应用
    @PostMapping("/openApp")
    public Result<Boolean> openApp() {
        OpenAppResponse appResponse = accountSessionService.openApp();
        return Result.success(appResponse != null);
    }
}