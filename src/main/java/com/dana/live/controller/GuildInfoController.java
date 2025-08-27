package com.dana.live.controller;

import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.dana.live.common.ErrorCode;
import com.dana.live.common.Result;
import com.dana.live.dto.GuildInfoDTO;
import com.dana.live.service.GuildInfoService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/guild/info")
public class GuildInfoController {

    @Autowired
    private GuildInfoService guildInfoService;

    /**
     * 通过用户ID查询公会信息
     */
    @GetMapping("/getGuildInfoByUserId")
    public Result<GuildInfoDTO> getGuildInfoByUserId(@RequestParam(name = "uid") String uid) {
        if (StringUtils.isBlank(uid)) {
            return Result.error(ErrorCode.PARAM_ERROR, "用户ID不能为空");
        }
        GuildInfoDTO guildInfo = guildInfoService.getGuildInfoByUserId(uid);
        return Result.success(guildInfo);
    }
}
