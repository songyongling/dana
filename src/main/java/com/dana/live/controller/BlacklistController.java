package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.BlacklistService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/account/black")
public class BlacklistController {

    @Autowired
    private BlacklistService blacklistService;

    /**
     * 更新黑名单(添加/移除)
     */
    @PostMapping("/update")
    public Result<Boolean> updateBlacklist(@RequestParam("tuid") String tuid, @RequestParam("type") String type) {
        Boolean isSuccess = blacklistService.updateBlacklist(tuid, type);
        return Result.success(isSuccess);
    }
}