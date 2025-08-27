package com.dana.live.vo;

import lombok.Data;
import java.io.Serializable;
import java.math.BigDecimal;

/**
 * 支付订单视图对象
 */
@Data
public class PaymentOrderVO implements Serializable {
    private static final long serialVersionUID = 1L;

    /**
     * 订单ID（系统生成的唯一标识）
     */
    private String orderId;

    /**
     * 用户ID
     */
    private String userId;

    /**
     * 商品ID
     */
    private String productId;

    /**
     * 商品名称（冗余字段，便于前端展示）
     */
    private String productName;

    /**
     * 订单金额（人民币）
     */
    private BigDecimal amount;

    /**
     * 订单状态：0-待支付，1-支付成功，2-支付失败
     */
    private Integer status;

    /**
     * 订单状态描述（如"待支付"）
     */
    private String statusDesc;

    /**
     * 支付平台（如"google"）
     */
    private String platform;

    /**
     * 平台名称（如"Google Play"）
     */
    private String platformName;

    /**
     * 订单创建时间（格式化字符串，如"2024-07-01 10:30:00"）
     */
    private String createTime;

    /**
     * 支付截止时间（订单有效期，如15分钟，格式同上）
     */
    private String expireTime;

    /**
     * 交易ID（支付平台返回，支付成功后才有值）
     */
    private String transactionId;
}