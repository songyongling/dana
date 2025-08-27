package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.PaymentOrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/payment/order/apple")
public class ApplePaymentOrderController {

    @Autowired
    private PaymentOrderService orderService;

    /**
     * 创建Apple App Store支付订单
     */
    @PostMapping("/create")
    public Result<String> createAppleOrder(@RequestParam(name = "goodsId") String goodsId, @RequestParam(name = "goodsType") Integer goodsType) {
        String orderId = orderService.createOrder(goodsId, goodsType, "apple");
        return Result.success(orderId);
    }

    /**
     * 苹果订单验证（V1，给iOS用）
     */
    @PostMapping("/verify")
    public Result<Boolean> appleOrderVerify(@RequestParam(name = "orderId") String orderId,
                                       @RequestParam(name = "goodsId") String goodsId,
                                       @RequestParam(name = "purchaseToken") String purchaseToken,
                                       @RequestParam(name = "purchaseId") String purchaseId) {
        Boolean isSuccess = orderService.verifyOrder(orderId, goodsId, purchaseToken, purchaseId);
        return Result.success(isSuccess);
    }
}
