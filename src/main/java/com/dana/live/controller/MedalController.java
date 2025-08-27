package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.request.WearMedalRequest;
import com.dana.live.service.MedalService;
import com.dana.live.vo.MedalCateModel;
import com.dana.live.vo.MedalConfigModel;
import com.dana.live.vo.MedalModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/account/medal")
public class MedalController {

    @Autowired
    private MedalService medalService;

    /**
     * 获取佩戴的勋章
     */
    @GetMapping("/getWearGroup")
    public Result<MedalModel> getWearMedal() {
        // 获取当前用户ID，这里简化处理
        Long userId = 1L;
        MedalModel medal = medalService.getWearMedal(userId);
        return Result.success(medal);
    }

    /**
     * 根据用户ID获取勋章
     */
    @GetMapping("/getByUserId")
    public Result<List<MedalModel>> getByUserId() {
        Long userId = 1L;
        List<MedalModel> medals = medalService.getByUserId(userId);
        return Result.success(medals);
    }

    /**
     * 获取所有勋章
     */
    @GetMapping("/getAll")
    public Result<MedalConfigModel> getAll() {
        MedalConfigModel medals = medalService.getAll();
        return Result.success(medals);
    }

    /**
     * 佩戴勋章组
     *
     * @param request 包含勋章ID列表的请求体
     * @return 操作是否成功
     */
    @PostMapping("/wearGroup")
    public Result<Boolean> wearMedalGroup(@RequestBody WearMedalRequest request) {
        boolean success = medalService.wearMedalGroup(request.getList());
        return Result.success(success);
    }

    /**
     * 分页获取勋章列表
     */
    @GetMapping("/getPageList")
    public Result<MedalConfigModel> getMedalPageList(
            @RequestParam("tabId") Integer tabId,
            @RequestParam("page") Integer page,
            @RequestParam("visitor") Integer visitor,
            @RequestParam(value = "pageSize", defaultValue = "10") Integer pageSize,
            @RequestParam(value = "userState", required = false) Integer userState
    ) {
        return Result.success(medalService.getMedalPageList(tabId, page, visitor, pageSize, userState));
    }

    /**
     * 获取勋章分组/分类列表
     */
    @GetMapping("/getTabList")
    public Result<List<MedalCateModel>> getMedalTabList() {
        return Result.success(medalService.getMedalTabList());
    }
}