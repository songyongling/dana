package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.dto.*;
import com.dana.live.response.DressConfigV2Response;
import com.dana.live.service.DressService;
import com.dana.live.service.UserHeadwearService;
import com.dana.live.service.UserVehicleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/props/dress")
public class UserHeadwearController {

    @Autowired
    private UserHeadwearService userHeadwearService;

    @Autowired
    private UserVehicleService userVehicleService;

    @Autowired
    private DressService dressService;

    /**
     * 查询用户当前佩戴的头饰
     */
    @GetMapping("/findUserHeadwear")
    public Result<List<UserPropDTO>> findUserHeadwear(@RequestParam(name = "uid") String userId) {
        List<UserPropDTO> headwear = userHeadwearService.getUserWearingHeadwear(userId);
        return Result.success(headwear);
    }

    /**
     * 查询用户当前佩戴的座驾
     */
    @GetMapping("/findUserVehicle")
    public Result<List<UserPropDTO>> findUserVehicle(@RequestParam(name = "uid") String userId) {
        List<UserPropDTO> vehicle = userVehicleService.getUserWearingVehicle(userId);
        return Result.success(vehicle);
    }

    /**
     * 获取装饰配置（头像框列表）
     */
    @GetMapping("/getDressConfigLists/v2")
    public Result<DressConfigV2Response> getDressConfigV2() { // type="avatar_frame"
        DressConfigV2Response configs = dressService.getDressConfigs();
        return Result.success(configs);
    }

    /**
     * 装扮列表（所有可用装扮）
     */
    @GetMapping("/get")
    public Result<List<DressConfigDTO>> getDecorationList(
            @RequestParam(name = "type") Integer type) {
        List<DressConfigDTO> configs = dressService.getDecorationList(type);
        return Result.success(configs);
    }

    /**
     * 我的背包（用户已拥有的装扮）
     */
    @PostMapping("/myDress")
    public Result<List<UserDressDTO>> getMyBackPack(
            @RequestParam(required = false) String type) {
        List<UserDressDTO> dressList = dressService.getMyBackPack(type);
        return Result.success(dressList);
    }

    /**
     * 财富等级（用户当前等级及配置）
     */
    @GetMapping("/getDressConfigLists")
    public Result<WealthLevelDTO> getWealthLevelDetail(@RequestParam String userId) {
        WealthLevelDTO levelDTO = dressService.getWealthLevelDetail(userId);
        return Result.success(levelDTO);
    }

    /**
     * 装扮兑换
     */
    @PostMapping("/convert")
    public Result<Integer> exchangeDress(@RequestParam(name = "did") String did) {
        Integer num = dressService.exchangeDress(did);
        return Result.success(num);
    }

    /**
     * 选中/卸下装扮
     */
    @PostMapping("/update")
    public Result<?> updateDressStatus(@RequestBody DressUpdateDTO request) {
        dressService.updateDressStatus(request);
        return Result.success();
    }
}