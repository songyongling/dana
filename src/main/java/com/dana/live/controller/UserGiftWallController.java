package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.UserGiftWallService;
import com.dana.live.vo.GiftWallListVO;
import com.dana.live.vo.GiftWallVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/account/user")
public class UserGiftWallController {

    @Autowired
    private UserGiftWallService userGiftWallService;

    /**
     * 礼物图鉴
     * 对应 RequestApi.giftWallList
     * 获取用户的礼物图鉴，包括已点亮和未点亮的礼物列表
     */
    @GetMapping("/profileGiftWall")
    public Result<GiftWallListVO> getProfileGiftWall(@RequestParam String uid) {
        GiftWallListVO giftWallList = userGiftWallService.getProfileGiftWall(uid);
        return Result.success(giftWallList);
    }

    /**
     * 礼物墙
     * 对应 RequestApi.giftWall
     * 获取用户收到的礼物墙（按时间倒序，默认展示最近30条）
     */
    @GetMapping("/giftWall")
    public Result<GiftWallVO> giftWall(
            @RequestParam String userId, // 接收礼物的用户ID
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "30") Integer size,
            @RequestParam(required = false) String sortType) { // 排序类型：time-按时间，count-按数量

        GiftWallVO giftWall = userGiftWallService.getUserGiftWall(userId, page, size, sortType);
        return Result.success(giftWall);
    }
}