package com.dana.live.common;

import lombok.AllArgsConstructor;
import lombok.Getter;

// 订单状态枚举
@Getter
@AllArgsConstructor
public enum OrderStatus {
    PENDING(0, "待支付"),
    SUCCESS(1, "支付成功"),
    FAILED(2, "支付失败"),
    REFUNDED(3, "已退款");

    private final Integer code;
    private final String desc;
}
