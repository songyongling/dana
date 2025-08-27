package com.dana.live.vo;

import lombok.Data;

// 兑换结果VO
@Data
public class ExchangeResultVO {
    private String userId;
    private Long diamondUsed; // 已使用钻石
    private Long goldGained; // 获得金币
    private Integer exchangeRate; // 兑换比例
    private Long timestamp; // 兑换时间戳
}
