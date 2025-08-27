package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.entity.Moments;
import com.dana.live.service.MomentsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/dynamic")
public class MomentsController {

    @Autowired
    private MomentsService momentsService;

    /**
     * 获取动态列表
     */
    @GetMapping("/list")
    public Result<List<Moments>> getMomentsList(
            @RequestParam(value = "userId", required = false) Long userId,
            @RequestParam(value = "pageSize", defaultValue = "20") Integer pageSize,
            @RequestParam(value = "pageNum", defaultValue = "1") Integer pageNum) {

        List<Moments> moments = momentsService.getMomentsList(userId, pageSize, pageNum);
        return Result.success(moments);
    }

    /**
     * 动态点赞
     */
    @PostMapping("/like")
    public Result<Boolean> likeMoment(
            @RequestParam("userId") Long userId,
            @RequestParam("momentId") Long momentId) {

        boolean result = momentsService.likeMoment(userId, momentId);
        return Result.success(result);
    }

    /**
     * 取消动态点赞
     */
    @PostMapping("/unlike")
    public Result<Boolean> cancelLike(
            @RequestParam("userId") Long userId,
            @RequestParam("momentId") Long momentId) {

        boolean result = momentsService.cancelLike(userId, momentId);
        return Result.success(result);
    }
}