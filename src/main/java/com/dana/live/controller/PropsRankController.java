package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.RankService;
import com.dana.live.vo.RankTop3Vo;
import com.dana.live.vo.UserInfoOfRank;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/v1/props/rank")
public class PropsRankController {

    @Autowired
    private RankService rankService;

    /**
     * 获取房间日榜值
     */
    @GetMapping("/getRoomWealthOfDay")
    public Result<Integer> getRoomWealthOfDay(@RequestParam("rid") String rid) {
        Integer wealthOfDay = rankService.getRoomWealthOfDay(rid);
        return Result.success(wealthOfDay);
    }

    @GetMapping("/getRankTop3")
    public Result<RankTop3Vo> getRankTop3() {
        return Result.success(rankService.getRankTop3());
    }

    @GetMapping("/getWealthRankByDay")
    public Result<List<UserInfoOfRank>> getWealthRankByDay(@RequestParam(required = false) String rid, @RequestParam(defaultValue = "10") int limit) {
        return Result.success(rankService.getWealthRankByDay(rid, limit));
    }

    @GetMapping("/getWealthRankByWeek")
    public Result<List<UserInfoOfRank>> getWealthRankByWeek(@RequestParam(required = false) String rid, @RequestParam(defaultValue = "10") int limit) {
        return Result.success(rankService.getWealthRankByWeek(rid, limit));
    }

    @GetMapping("/getWealthRankByMonth")
    public Result<List<UserInfoOfRank>> getWealthRankByMonth(@RequestParam(required = false) String rid, @RequestParam(defaultValue = "10") int limit) {
        return Result.success(rankService.getWealthRankByMonth(rid, limit));
    }

    @GetMapping("/getCharmRankByDay")
    public Result<List<UserInfoOfRank>> getCharmRankByDay(@RequestParam(required = false) String rid, @RequestParam(defaultValue = "10") int limit) {
        return Result.success(rankService.getCharmRankByDay(rid, limit));
    }

    @GetMapping("/getCharmRankByWeek")
    public Result<List<UserInfoOfRank>> getCharmRankByWeek(@RequestParam(required = false) String rid, @RequestParam(defaultValue = "10") int limit) {
        return Result.success(rankService.getCharmRankByWeek(rid, limit));
    }

    @GetMapping("/getCharmRankByMonth")
    public Result<List<UserInfoOfRank>> getCharmRankByMonth(@RequestParam(required = false) String rid, @RequestParam(defaultValue = "10") int limit) {
        return Result.success(rankService.getCharmRankByMonth(rid, limit));
    }

    @GetMapping("/getRoomRankByDay")
    public Result<List<UserInfoOfRank>> getRoomRankByDay(@RequestParam(required = false) String rid, @RequestParam(defaultValue = "10") int limit) {
        return Result.success(rankService.getRoomRankByDay(rid, limit));
    }

    @GetMapping("/getRoomRankByWeek")
    public Result<List<UserInfoOfRank>> getRoomRankByWeek(@RequestParam(required = false) String rid, @RequestParam(defaultValue = "10") int limit) {
        return Result.success(rankService.getRoomRankByWeek(rid, limit));
    }

    @GetMapping("/getRoomRankByMonth")
    public Result<List<UserInfoOfRank>> getRoomRankByMonth(@RequestParam(required = false) String rid, @RequestParam(defaultValue = "10") int limit) {
        return Result.success(rankService.getRoomRankByMonth(rid, limit));
    }
}