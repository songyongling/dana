package com.dana.live.service;

import com.dana.live.vo.ContractListVO;

public interface RelationshipService {
    /**
     * 获取当前用户的契约关系列表
     * @param userId 当前用户ID
     * @param type 契约类型（可选）
     * @param page 页码
     * @param size 每页条数
     * @return 分页的契约关系列表
     */
    ContractListVO getMyRelationshipLists(String userId, String type, Integer page, Integer size);
}