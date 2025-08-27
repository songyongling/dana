package com.dana.live.response;

import lombok.Data;

import java.util.Date;

@Data
public class SubscriptionInfo {
    private String productId;
    private String transactionId;
    private String originalTransactionId;
    private Date purchaseDate;
    private Date expireDate;
    private Integer status; // 订阅状态：1-有效，2-过期，3-已取消
    private Boolean autoRenew; // 是否自动续费
    private Boolean firstPurchase; // 是否首次购买
    private String cancellationReason; // 取消原因
    private Integer autoRenewStatus; // 自动续费状态：1-正常，2-已取消
    private Date purchaseDateMs; // 购买时间（毫秒）
}