package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.request.AppleOrderVerifyV2Request;
import com.dana.live.service.ApplePaymentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/payment/order/apple_v2")
public class ApplePaymentOrderV2Controller {

    @Autowired
    private ApplePaymentService applePaymentService;

    /**
     * 苹果订单验证（V2，给iOS用）
     */
    @PostMapping("/apple_v2/verify")
    public Result<Boolean> appleOrderVerifyV2(@RequestBody AppleOrderVerifyV2Request request) {
        // 业务处理
        boolean success = applePaymentService.verifyAppleOrderV2(
                request.getGoodsId(),
                request.getPurchaseToken(),
                request.getGoodsType(),
                request.getPurchaseId()
        );
        return Result.success(success);
    }
}
