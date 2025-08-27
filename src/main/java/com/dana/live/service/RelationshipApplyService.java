package com.dana.live.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.dana.live.entity.RelationshipApply;

public interface RelationshipApplyService extends IService<RelationshipApply> {
    boolean applyRelationship(Long applicantId, Long targetId, Integer type, String reason);
    boolean acceptRelationship(Long targetId, Long applyId);
    boolean rejectRelationship(Long targetId, Long applyId);
    RelationshipApply getApplyInfo(Long applyId);
}