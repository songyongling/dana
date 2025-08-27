package com.dana.live.controller;

import com.dana.live.common.Result;
import com.dana.live.service.RelationshipService;
import com.dana.live.vo.ContractListVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/account/relationship")
public class RelationshipController {

    @Autowired
    private RelationshipService relationshipService;

    /**
     * 获取我的契约关系列表
     * 对应 RequestApi.contractMineList
     */
    @GetMapping("/getMyRelationshipLists")
    public Result<ContractListVO> getMyRelationshipLists(@RequestParam(required = false) String uid,
                                                         @RequestParam(required = false, defaultValue = "") String type,
                                                         @RequestParam(required = false, defaultValue = "1") Integer page,
                                                         @RequestParam(required = false, defaultValue = "20") Integer size) {
        ContractListVO contractList = relationshipService.getMyRelationshipLists(uid, type, page, size);
        return Result.success(contractList);
    }
} 