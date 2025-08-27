package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.RankService;
import com.dana.live.vo.RankListEntity;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/rank")
public class RankController {

    @Autowired
    private RankService rankService;

    /**
     * 全站榜单
     */
    @GetMapping("/rankList")
    public Result<RankListEntity> rankList(
            @RequestParam(required = false, defaultValue = "1") Integer rankType,
            @RequestParam(required = false, defaultValue = "1") Integer timeType,
            @RequestParam(required = false, defaultValue = "20") Integer pageSize,
            @RequestParam(required = false, defaultValue = "1") Integer pageNum) {
        RankListEntity entity = rankService.getRankList(rankType, timeType, pageSize, pageNum);
        return Result.success(entity);
    }

    /**
     * 守护榜单
     */
    @GetMapping("/guardList")
    public Result<RankListEntity> guardList(
            @RequestParam(required = false, defaultValue = "1") Integer timeType,
            @RequestParam(required = false, defaultValue = "20") Integer pageSize,
            @RequestParam(required = false, defaultValue = "1") Integer pageNum) {
        RankListEntity guardList = rankService.getGuardList(timeType, pageSize, pageNum);
        return Result.success(guardList);
    }
}