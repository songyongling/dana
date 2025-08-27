package com.dana.live.common;

import lombok.AllArgsConstructor;
import lombok.Getter;

// 支付渠道枚举
@Getter
@AllArgsConstructor
public enum PaymentChannel {
    HELIPAY(1, "合利宝"),
    WECHAT(2, "微信支付"),
    ALIPAY(3, "支付宝"),
    APPLE_PAY(4, "Apple Pay"),
    GOOGLE_PAY(5, "Google Pay");

    private final Integer code;
    private final String desc;
}
