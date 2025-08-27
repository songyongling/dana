package com.dana.live.controller;

import com.dana.live.common.BusinessException;
import com.dana.live.common.ErrorCode;
import com.dana.live.common.Result;
import com.dana.live.dto.GiftEntity;
import com.dana.live.dto.MultiSendGiftDTO;
import com.dana.live.service.GiftService;
import com.dana.live.vo.GiftSendResultVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.CollectionUtils;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/props")
public class GiftController {

    @Autowired
    private GiftService giftService;

    /**
     * 获取礼物配置
     */
    @GetMapping("/giftConfig/update/v2")
    public Result<GiftEntity> getGiftConfig() {
        GiftEntity entity = new GiftEntity();
        entity.setCategories(giftService.getGiftCategories());
        entity.setConfigs(giftService.getGiftConfigs());
        return Result.success(entity);
    }

    /**
     * 多人送礼接口
     */
    @PostMapping("/gift/multiSend")
    public Result<GiftSendResultVO> multiSendGift(
            @RequestParam("userId") String userId,
            @RequestBody MultiSendGiftDTO request) {

        // 参数校验
        if (CollectionUtils.isEmpty(request.getReceiverIds())) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "接收者不能为空");
        }

        if (request.getGiftId() == null) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "礼物ID不能为空");
        }

        if (request.getCount() == null || request.getCount() <= 0) {
            throw new BusinessException(ErrorCode.PARAM_ERROR, "礼物数量必须大于0");
        }

        GiftSendResultVO result = giftService.multiSendGift(userId, request);
        return Result.success(result);
    }
}
