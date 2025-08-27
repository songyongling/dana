package com.dana.live.controller;

import com.dana.live.service.CpService;
import com.dana.live.common.Result;
import com.dana.live.vo.CpVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/activity/cp")
public class CpActivityController {

    @Autowired
    private CpService cpService;

    /**
     * CP分页列表
     */
    @GetMapping("/page")
    public Result<CpVO> cpPage(@RequestParam("page") Integer page) {
        CpVO cpVO = cpService.getCpPage(page);
        return Result.success(cpVO);
    }

    /**
     * 取消CP
     */
    @PostMapping("/cancel")
    public Result<Boolean> cpCancel(@RequestParam("id") String id) {
        boolean success = cpService.cancelCp(id);
        return Result.success(success);
    }
}