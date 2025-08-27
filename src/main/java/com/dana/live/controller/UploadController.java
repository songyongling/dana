package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.OssService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequestMapping("/api/v1/party/oss")
public class UploadController {

    @Autowired
    private OssService ossService;

    @GetMapping("getSts")
    public Result<Map<String, Object>> getSts() {
        Map<String, Object> map = ossService.uploadAliyunOSS();
        return Result.success(map);
    }
}
