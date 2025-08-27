package com.dana.live.vo;

import lombok.Data;

import java.util.List;

// 送礼结果VO
@Data
public class GiftSendResultVO {
    private String senderId;
    private String giftId;
    private Integer count;
    private Long totalCost;
    private List<String> successReceivers;
    private List<String> failedReceivers;
}
