package com.dana.live.dto;

import lombok.Data;

import java.util.Date;
import java.util.List;

@Data
public class GiftWallDTO {
    // 礼物基础信息
    private String giftId;
    private String giftName;
    private String giftIcon; // 礼物图标
    private Long giftPrice; // 单份价格（虚拟币）

    // 赠送记录信息
    private Integer totalCount; // 该礼物收到的总数量
    private Long latestSenderId; // 最近赠送者ID
    private String latestSenderName; // 最近赠送者名称
    private Date latestSendTime; // 最近赠送时间
    private List<SenderInfo> topSenders; // 赠送数量最多的前3名用户（可选）

    @Data
    public class SenderInfo {
        private String userId;
        private String username;
        private String avatar;
        private Integer sendCount; // 赠送数量
    }
}