package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.request.BindRelationshipRequest;
import com.dana.live.request.RejectBindRelationshipRequest;
import com.dana.live.request.UnBindRelationshipRequest;
import com.dana.live.service.UserRelationshipService;
import com.dana.live.vo.ContractVO;
import com.dana.live.vo.RelationshipApplyInfoVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/user")
public class UserRelationshipController {

    @Autowired
    private UserRelationshipService userRelationshipService;

    /**
     * 获取契约关系申请信息
     * 对应 RequestApi.getRelationshipApplyInfo
     */
    @GetMapping("/getRelationshipApplyInfo")
    public Result<RelationshipApplyInfoVO> getRelationshipApplyInfo(@RequestParam("userId") String userId) {
        RelationshipApplyInfoVO info = userRelationshipService.getRelationshipApplyInfo(userId);
        return Result.success(info);
    }

    /**
     * 绑定契约关系
     * 对应 RequestApi.contractBind
     */
    @PostMapping("/bindRelationship")
    public Result<Boolean> bindRelationship(@RequestBody BindRelationshipRequest request) {
        boolean success = userRelationshipService.bindRelationship(request);
        return Result.success(success);
    }

    /**
     * 解除契约关系
     * 对应 RequestApi.contractBindRemove
     */
    @PostMapping("/unBindRelationship")
    public Result<Boolean> unBindRelationship(@RequestBody UnBindRelationshipRequest request) {
        boolean success = userRelationshipService.unBindRelationship(request);
        return Result.success(success);
    }

    /**
     * 检查解锁契约关系
     * 对应 RequestApi.contractBindRemoveCheck
     */
    @GetMapping("/checkUnlockRelationship")
    public Result<Boolean> checkUnlockRelationship(@RequestParam("userId") String userId) {
        boolean canUnlock = userRelationshipService.checkUnlockRelationship(userId);
        return Result.success(canUnlock);
    }

    /**
     * 拒绝绑定契约关系
     * 对应 RequestApi.contractBindRefuse
     */
    @PostMapping("/rejectBindRelationship")
    public Result<Boolean> rejectBindRelationship(@RequestBody RejectBindRelationshipRequest request) {
        boolean success = userRelationshipService.rejectBindRelationship(request);
        return Result.success(success);
    }

    /**
     * 获取我的契约关系列表
     * 对应 RequestApi.contractUnlock
     */
    @GetMapping("/unlockRelationshipSeat")
    public Result<List<ContractVO>> unlockRelationshipSeat(@RequestParam("userId") String userId) {
        List<ContractVO> contracts = userRelationshipService.unlockRelationshipSeat(userId);
        return Result.success(contracts);
    }
}