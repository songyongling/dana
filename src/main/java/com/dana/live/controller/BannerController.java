package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.request.SaveLogRequest;
import com.dana.live.service.BannerService;
import com.dana.live.vo.PopupEntity;
import com.dana.live.vo.TabRoomBannerListEntity;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/party/popup")
public class BannerController {

    @Autowired
    private BannerService bannerService;

    /**
     * 举报
     */
    @PostMapping("/inform")
    public Result<String> reportAdd(@RequestParam("reason") String reason, @RequestParam("content") String content,
                                    @RequestParam("data_id") String dataId, @RequestParam("pic") String pic) {
        boolean isSuccess = bannerService.reportAdd(reason, content, dataId, pic);
        return Result.success(isSuccess ? "举报成功" : "举报失败");
    }

    /**
     * 获取房间banner
     */
    @GetMapping("/getList")
    public Result<List<PopupEntity>> getPopupList(@RequestParam("rid") String rid) {
        return Result.success(bannerService.getPopupList(rid));
    }

    /**
     * log
     */
    @PostMapping("/saveLog")
    public Result<Boolean> saveLog(@RequestBody List<SaveLogRequest> params) {
        return Result.success(bannerService.saveLog(params));
    }

    /**
     * 获取首页banner
     */
    @GetMapping("/getBanner")
    public Result<List<TabRoomBannerListEntity>> getHomeBanners() {
        return Result.success(bannerService.getHomeBanners());
    }

    /**
     * 获取banner（按类型）
     */
    @GetMapping("/getBannerByType")
    public Result<List<TabRoomBannerListEntity>> getCommonBanners(@RequestParam("type") String type) {
        return Result.success(bannerService.getCommonBanners(type));
    }
}