package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.PaymentOrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/payment/order/google")
public class PaymentOrderController {

    @Autowired
    private PaymentOrderService orderService;

    /**
     * 创建Google Play支付订单
     */
    @PostMapping("/create")
    public Result<String> createOrder(@RequestParam(name = "goodsId") String goodsId, @RequestParam(name = "goodsType") Integer goodsType) {
        String order = orderService.createOrder(goodsId, goodsType, "google");
        return Result.success(order);
    }

    // 订单验证接口
    @PostMapping("/verify")
    public Result<Boolean> verifyOrder(@RequestParam(name = "orderId") String orderId,
                                       @RequestParam(name = "goodsId") String goodsId,
                                       @RequestParam(name = "purchaseToken") String purchaseToken,
                                       @RequestParam(name = "purchaseId") String purchaseId) {
        Boolean isSuccess = orderService.verifyOrder(orderId, goodsId, purchaseToken, purchaseId);
        return Result.success(isSuccess);
    }
}