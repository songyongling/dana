package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.HelipayService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/payment/payout/apply")
public class HelipayController {

    @Autowired
    private HelipayService helipayService;

    /**
     * 合利宝充值接口
     */
    @PostMapping("/helipay")
    public Result<Boolean> helipayRecharge(@RequestParam("username") String username,
                                           @RequestParam("idcard") String idcard,
                                           @RequestParam("bankName") String bankName,
                                           @RequestParam("bankNo") String bankNo,
                                           @RequestParam("bankProvince") String bankProvince,
                                           @RequestParam("bankCity") String bankCity,
                                           @RequestParam("mobile") String mobile,
                                           @RequestParam("amount") String amount,
                                           @RequestParam("currency") String currency) {

        Boolean isSuccess = helipayService.helipayRecharge(username, idcard, bankName, bankNo, bankProvince, bankCity, mobile, amount, currency);
        return Result.success(isSuccess);
    }
}
