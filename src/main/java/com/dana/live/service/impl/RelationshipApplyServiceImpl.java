package com.dana.live.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.dana.live.entity.RelationshipApply;
import com.dana.live.mapper.RelationshipApplyMapper;
import com.dana.live.service.RelationshipApplyService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;

@Service
public class RelationshipApplyServiceImpl extends ServiceImpl<RelationshipApplyMapper, RelationshipApply> implements RelationshipApplyService {

    @Autowired
    private RelationshipApplyMapper relationshipApplyMapper;

    @Override
    @Transactional
    public boolean applyRelationship(Long applicantId, Long targetId, Integer type, String reason) {
        // 检查是否已存在相同类型的申请
        RelationshipApply existApply = relationshipApplyMapper.selectByApplicantAndTarget(
                applicantId, targetId, type
        );

        if (existApply != null) {
            // 如果申请已存在且状态为待处理，则不重复创建
            if (existApply.getStatus() == 0) {
                return false;
            }

            // 否则更新申请
            existApply.setStatus(0);
            existApply.setReason(reason);
            existApply.setCreateTime(new Date());
            return relationshipApplyMapper.updateById(existApply) > 0;
        }

        // 创建新申请
        RelationshipApply apply = new RelationshipApply();
        apply.setApplicantId(applicantId);
        apply.setTargetId(targetId);
        apply.setType(type);
        apply.setStatus(0);
        apply.setReason(reason);
        apply.setCreateTime(new Date());

        return relationshipApplyMapper.insert(apply) > 0;
    }

    @Override
    @Transactional
    public boolean acceptRelationship(Long targetId, Long applyId) {
        // 验证申请存在且属于该用户
        RelationshipApply apply = relationshipApplyMapper.selectById(applyId);
        if (apply == null || !apply.getTargetId().equals(targetId) || apply.getStatus() != 0) {
            return false;
        }

        // 接受申请
        apply.setStatus(1);
        return relationshipApplyMapper.updateById(apply) > 0;
    }

    @Override
    @Transactional
    public boolean rejectRelationship(Long targetId, Long applyId) {
        // 验证申请存在且属于该用户
        RelationshipApply apply = relationshipApplyMapper.selectById(applyId);
        if (apply == null || !apply.getTargetId().equals(targetId) || apply.getStatus() != 0) {
            return false;
        }

        // 拒绝申请
        apply.setStatus(2);
        return relationshipApplyMapper.updateById(apply) > 0;
    }

    @Override
    public RelationshipApply getApplyInfo(Long applyId) {
        return relationshipApplyMapper.selectById(applyId);
    }
}