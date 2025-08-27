package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.GiftWallService;
import com.dana.live.vo.GiftStockModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/props/giftWall")
public class GiftWallController {
    @Autowired
    private GiftWallService giftWallService;

    @GetMapping("/getGiftWallByUserId")
    public Result<GiftStockModel> getGiftWallByUserId() {
        GiftStockModel gifts = giftWallService.getGiftWallByUserId();
        return Result.success(gifts);
    }
}