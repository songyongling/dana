package com.dana.live.dto;

import lombok.Data;

@Data
public class RelationshipDTO {
    private String contractId; // 契约ID
    private String targetUserId; // 对方用户ID
    private String targetUsername; // 对方用户名
    private String targetAvatar; // 对方头像
    private String type; // 契约类型
    private String contractName; // 契约名称
    private String createTime; // 建立时间（格式化）
    private String expireTime; // 过期时间（格式化，null表示永久）
    private Boolean isExpired; // 是否已过期
}
