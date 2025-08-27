package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.ActivityBoxService;
import com.dana.live.vo.ActivityBoxModel;
import com.dana.live.vo.ActivityBoxRewardModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/v1/activity/box")
public class ActivityBoxController {

    @Autowired
    private ActivityBoxService activityBoxService;

    // 1. 获取奖励
    @GetMapping("/getReward")
    public Result<List<ActivityBoxRewardModel>> getReward(@RequestParam("rid") String rid, @RequestParam("lv") int lv, @RequestParam("time") int time) {
        return Result.success(activityBoxService.getReward(rid, lv, time));
    }

    // 2. 获取当前宝箱
    @GetMapping("/getNow")
    public Result<ActivityBoxModel> getNow(@RequestParam("rid") String rid) {
        return Result.success(activityBoxService.getNow(rid));
    }

    // 3. 获取宝箱详情
    @GetMapping("/getDetail")
    public Result<ActivityBoxModel> getDetail(@RequestParam("rid") String rid, @RequestParam("lv") int lv, @RequestParam("time") int time) {
        return Result.success(activityBoxService.getDetail(rid, lv, time));
    }

    // 4. 获取上次开启的宝箱
    @GetMapping("/getLastOpen")
    public Result<ActivityBoxModel> getLastOpen(@RequestParam("ruid") String ruid) {
        return Result.success(activityBoxService.getLastOpen(ruid));
    }

    /**
     * 获取宝箱配置列表
     */
    @GetMapping("/getConfig")
    public Result<List<ActivityBoxModel>> getConfig() {
        return Result.success(activityBoxService.getConfig());
    }
}