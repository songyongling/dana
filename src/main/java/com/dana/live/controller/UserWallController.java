package com.dana.live.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.dana.live.common.Result;
import com.dana.live.service.UserWalletService;
import com.dana.live.vo.RechargeRecordVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/props/userWall")
public class UserWallController {

    @Autowired
    private UserWalletService walletService;

    /**
     * 钻石兑换金币
     */
    @PostMapping("/setCoinExchangeDiamond")
    public Result<Boolean> diamondExchange(@RequestParam("diamond") String diamond) {
        Boolean isSuccess = walletService.exchangeDiamondToGold(diamond);
        return Result.success(isSuccess);
    }

    /**
     * 获取金币/钻石充值明细
     */
    @GetMapping("/getMyGoldList")
    public Result<Page<RechargeRecordVO>> getMyGoldList(
            @RequestParam(value = "status", defaultValue = "0") String status,
            @RequestParam(value = "date") String date,
            @RequestParam(value = "type") String type,
            @RequestParam(value = "page", required = false, defaultValue = "1") Integer pageNum,
            @RequestParam(value = "pageSize", required = false, defaultValue = "10") Integer pageSize) {

        Page<RechargeRecordVO> result = walletService.getRechargeRecords(status, date, type, pageNum, pageSize);
        return Result.success(result);
    }
}
