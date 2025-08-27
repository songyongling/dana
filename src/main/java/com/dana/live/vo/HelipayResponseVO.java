package com.dana.live.vo;

import lombok.Data;

import java.math.BigDecimal;

// 充值响应VO
@Data
public class HelipayResponseVO {
    private String orderId;
    private BigDecimal amount;
    private String payUrl; // 支付链接
    private String formData; // 表单数据（如需表单提交）
    private Long expireTime; // 过期时间戳
}

