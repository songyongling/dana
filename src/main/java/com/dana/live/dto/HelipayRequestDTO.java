package com.dana.live.dto;

import lombok.Data;

import java.math.BigDecimal;

// 充值请求DTO
@Data
public class HelipayRequestDTO {
    /**
     * 充值金额（人民币，元）
     */
    private BigDecimal amount;

    /**
     * 支付方式：1-微信，2-支付宝，3-银联
     */
    private Integer payType;

    /**
     * 客户端IP
     */
    private String clientIp;
}
