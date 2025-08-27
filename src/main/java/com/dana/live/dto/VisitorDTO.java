package com.dana.live.dto;

import lombok.Data;

@Data
public class VisitorDTO {
    private String visitorId; // 游客ID（访问者）
    private String targetUserId; // 目标用户ID（被访问者）
    private String source; // 访问来源（如"room-房间ID"、"search-搜索"、"recommend-推荐"）
    private Long visitTime; // 访问时间戳（可选，后端可自动生成）
}
