package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.dto.AppVersionDTO;
import com.dana.live.service.AppVersionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/party/version")
public class AppUpdateController {

    @Autowired
    private AppVersionService appVersionService;

    /**
     * 版本更新
     */
    @GetMapping("/detect")
    public Result<AppVersionDTO> detect(
            @RequestParam("version") String version,
            @RequestParam("channel") String channel) {

        AppVersionDTO appVersionDTO = appVersionService.getLatestVersion(version, channel);
        return Result.success(appVersionDTO);
    }
}
