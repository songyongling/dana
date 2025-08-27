package com.dana.live.dto;

import lombok.Data;
import javax.validation.constraints.NotBlank;
import java.io.Serializable;

/**
 * 订单验证请求DTO
 */
@Data
public class OrderVerifyDTO implements Serializable {
    private static final long serialVersionUID = 1L;

    /**
     * 订单ID（必传，系统生成的订单号）
     */
    @NotBlank(message = "订单ID不能为空")
    private String orderId;

    /**
     * 支付平台返回的购买令牌（如Google Play的purchaseToken）
     */
    @NotBlank(message = "购买令牌不能为空")
    private String purchaseToken;

    /**
     * 支付平台交易号（可选，部分平台需要）
     */
    private String transactionId;

    /**
     * 支付完成时间（客户端记录的支付时间，毫秒时间戳）
     */
    private Long payTime;
}