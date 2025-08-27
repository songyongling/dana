package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.entity.GiftExhibition;
import com.dana.live.entity.GiftExhibitionAward;
import com.dana.live.service.GiftExhibitionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/giftHail")
public class GiftExhibitionController {

    @Autowired
    private GiftExhibitionService giftExhibitionService;

    /**
     * 获取礼物展馆列表
     */
    @GetMapping("/list")
    public Result<List<GiftExhibition>> getExhibitionList() {
        return Result.success(giftExhibitionService.getActiveExhibitions());
    }

    /**
     * 获取礼物展馆奖励
     */
    @PostMapping("/getSettleAWard")
    public Result<GiftExhibitionAward> getExhibitionAward(
            @RequestParam("userId") Long userId,
            @RequestParam("exhibitionId") Integer exhibitionId,
            @RequestParam("awardId") Integer awardId) {

        return Result.success(giftExhibitionService.receiveAward(userId, exhibitionId, awardId));
    }
}
