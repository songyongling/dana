package com.dana.live.service;

import com.dana.live.entity.UserRelationshipConfig;
import com.dana.live.request.BindRelationshipRequest;
import com.dana.live.request.RejectBindRelationshipRequest;
import com.dana.live.request.UnBindRelationshipRequest;
import com.dana.live.vo.ContractVO;
import com.dana.live.vo.RelationshipApplyInfoVO;
import com.dana.live.vo.UserRelationVO;
import com.dana.live.vo.UserRelationshipConfigVO;

import java.util.List;

public interface UserRelationshipService {
    UserRelationshipConfigVO getRelationshipConfig(String userId);

    void setRelationshipConfig(UserRelationshipConfig config);

    List<UserRelationVO> getRelationshipRank(String userId, Integer limit);

    RelationshipApplyInfoVO getRelationshipApplyInfo(String userId);

    boolean bindRelationship(BindRelationshipRequest request);

    boolean unBindRelationship(UnBindRelationshipRequest request);

    boolean checkUnlockRelationship(String userId);

    boolean rejectBindRelationship(RejectBindRelationshipRequest request);

    List<ContractVO> unlockRelationshipSeat(String userId);
}
