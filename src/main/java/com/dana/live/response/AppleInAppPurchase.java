package com.dana.live.response;

import lombok.Data;

import java.util.Date;

@Data
public class AppleInAppPurchase {
    /**
     * 商品ID
     */
    private String productId;

    /**
     * 交易ID
     */
    private String transactionId;

    /**
     * 原始交易ID
     */
    private String originalTransactionId;

    /**
     * 购买时间（UTC时间戳）
     */
    private Date purchaseDate;

    /**
     * 过期时间（订阅才有）
     */
    private Date expirationDate;

    /**
     * 是否是自动续费
     */
    private String isAutoRenew;

    /**
     * 购买时间（毫秒）
     */
    private Date purchaseDateMs;

    /**
     * 过期时间（毫秒）
     */
    private Date expirationDateMs;

    /**
     * 交易状态
     */
    private String cancellationReason;

    /**
     * 自动续费状态
     */
    private Integer autoRenewStatus;

    // 其他可能的字段...
}
