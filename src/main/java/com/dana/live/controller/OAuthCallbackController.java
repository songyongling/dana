package com.dana.live.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class OAuthCallbackController {
    // 1. 回调接口，接收code
    @GetMapping("/callback")
    public String callback(@RequestParam(value = "code", required = false) String code) {
        return code;
    }
}
