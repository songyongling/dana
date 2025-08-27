package com.dana.live.controller;

import com.dana.live.common.ErrorCode;
import com.dana.live.common.Result;
import com.dana.live.dto.BuyNobleRequestDTO;
import com.dana.live.dto.NobleConfigDTO;
import com.dana.live.dto.NobleDetailDTO;
import com.dana.live.service.NobleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/noble")
public class NobleController {

    @Autowired
    private NobleService nobleService;

    /**
     * 查询用户贵族等级详情
     */
    @GetMapping("/getLists")
    public Result<NobleDetailDTO> getNobleDetail(@RequestParam String userId) {
        NobleDetailDTO detail = nobleService.getUserNobleDetail(userId);
        return Result.success(detail);
    }

    @GetMapping("/config")
    public Result<List<NobleConfigDTO>> getNobleConfig() {
        List<NobleConfigDTO> configs = nobleService.getNobleConfigs();
        return Result.success(configs);
    }

    @PostMapping("/buyNobleLevel")
    public Result<NobleDetailDTO> buyNobleLevel(@RequestBody BuyNobleRequestDTO request) {
        // 校验参数
        if (request.getTargetLevel() == null || request.getTargetLevel() < 1) {
            return Result.error(ErrorCode.PARAM_ERROR, "目标等级必须>=1");
        }
        NobleDetailDTO result = nobleService.buyNobleLevel(request);
        return Result.success(result);
    }
}
