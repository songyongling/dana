package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.UserWalletService;
import com.dana.live.vo.UserWalletVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/props/userWall")
public class UserWalletController {

    @Autowired
    private UserWalletService userWalletService;

    /**
     * 获取用户钱包信息（金币/钻石）
     */
    @GetMapping("/getGoldInfo")
    public Result<UserWalletVO> getGoldInfo() {
        UserWalletVO wallet = userWalletService.getWalletInfo();
        return Result.success(wallet);
    }
}
