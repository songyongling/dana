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
@RequestMapping("/api/v1/payment/products/google")
public class PaymentProductController {

    @Autowired
    private PaymentProductService productService;

    /**
     * 获取Google Play内购商品列表
     */
    @GetMapping("/list")
    public Result<List<PaymentProductVO>> getDiamondList() {
        List<PaymentProductVO> products = productService.getProductsByPlatform("google");
        return Result.success(products);
    }
}
