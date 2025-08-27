package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.request.WearMedalRequest;
import com.dana.live.service.TitleService;
import com.dana.live.vo.MedalConfigModel;
import com.dana.live.vo.MedalModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/account/title")
public class TitleController {

    @Autowired
    private TitleService titleService;

    // 1. 获取佩戴头衔
    @GetMapping("/getWearGroup")
    public Result<List<MedalModel>> getTitleWearGroup(
            @RequestParam("userId") String userId,
            @RequestParam(value = "limit", required = false) Integer limit) {
        return Result.success(titleService.getTitleWearGroup(userId, limit));
    }

    // 2. 获取用户头衔
    @GetMapping("/getByUserId")
    public Result<List<MedalModel>> getTitleByUserId(@RequestParam("userId") String userId) {
        return Result.success(titleService.getTitleByUserId(userId));
    }

    // 3. 获取全部头衔
    @GetMapping("/getAll")
    public Result<MedalConfigModel> getAllTitles(@RequestParam("visitor") Integer visitor) {
        return Result.success(titleService.getAllTitles(visitor));
    }

    // 4. 佩戴头衔
    @PostMapping("/wearGroup")
    public Result<Boolean> wearTitleGroup(@RequestBody WearMedalRequest request) {
        return Result.success(titleService.wearTitleGroup(request.getList()));
    }

    // 5. 头衔分页
    @GetMapping("/getPageList")
    public Result<MedalConfigModel> getTitlePageList(
            @RequestParam("tabId") Integer tabId,
            @RequestParam("page") Integer page,
            @RequestParam("visitor") Integer visitor,
            @RequestParam(value = "pageSize", defaultValue = "10") Integer pageSize,
            @RequestParam(value = "userState", required = false) Integer userState) {
        return Result.success(titleService.getTitlePageList(tabId, page, visitor, pageSize, userState));
    }
}