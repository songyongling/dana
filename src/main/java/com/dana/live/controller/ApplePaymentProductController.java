package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.PaymentProductService;
import com.dana.live.vo.PaymentProductVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/v1/payment/products/apple")
public class ApplePaymentProductController {

    @Autowired
    private PaymentProductService productService;

    /**
     * 获取Apple App Store内购商品列表
     */
    @GetMapping("/list")
    public Result<List<PaymentProductVO>> getAppleDiamondList() {
        List<PaymentProductVO> products = productService.getProductsByPlatform("apple");
        return Result.success(products);
    }
}