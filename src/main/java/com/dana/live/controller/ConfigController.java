package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.SystemConfigService;
import com.dana.live.vo.DanaConfigVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/party/version")
public class ConfigController {

    @Autowired
    private SystemConfigService configService;

    /**
     * 获取公共配置
     */
    @GetMapping("/getPublicConfig")
    public Result<DanaConfigVO> getPublicConfig() {
        DanaConfigVO config = configService.getPublicConfig();
        return Result.success(config);
    }
}