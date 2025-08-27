package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.PartyVerifyService;
import com.dana.live.vo.GameListModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/v1/party/tp/verify")
public class PartyVerifyController {

    @Autowired
    private PartyVerifyService partyVerifyService;

    /**
     * 获取游戏列表
     */
    @GetMapping("/getGameList")
    public Result<List<GameListModel>> getGameList() {
        return Result.success(partyVerifyService.getGameList());
    }

    /**
     * 获取游戏token
     */
    @GetMapping("/getToken")
    public Result<String> getToken() {
        return Result.success(partyVerifyService.getToken());
    }
}