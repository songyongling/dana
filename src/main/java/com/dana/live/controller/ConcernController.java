package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.ConcernService;
import com.dana.live.vo.UserInfoCountVO;
import com.dana.live.vo.UserNumVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.dana.live.vo.RelationListVO;

@RestController
@RequestMapping("/api/v1/account/concern")
public class ConcernController {
    @Autowired
    private ConcernService service;

    @PostMapping("/visitor")
    public Result<Boolean> visitorAdd(@RequestParam String tuid) {
        boolean isSuccess= service.visitorAdd(tuid);
        return Result.success(isSuccess);
    }

    @PostMapping("/getList")
    public Result<RelationListVO> getRelationList(
            @RequestParam String type,
            @RequestParam Integer page,
            @RequestParam(required = false) String keyword) {
        RelationListVO vo = service.getRelationList(type, page, keyword);
        return Result.success(vo);
    }

    @PostMapping("/update")
    public Result<Boolean> followUid(@RequestParam String toUid, @RequestParam String status) {
        service.followUid(toUid, status);
        return Result.success(true);
    }

    @GetMapping("/getCount")
    public Result<UserNumVO> getMineInfoCount() {
        UserNumVO vo = service.getMineInfoCount();
        return Result.success(vo);
    }

    @GetMapping("/getUserProfileCount")
    public Result<UserInfoCountVO> getUserProfileCount(@RequestParam String uid) {
        UserInfoCountVO vo = service.getUserProfileCount(uid);
        return Result.success(vo);
    }
}
