package com.dana.live.common;

import lombok.AllArgsConstructor;
import lombok.Getter;

// 兑换类型枚举
@Getter
@AllArgsConstructor
public enum ExchangeType {
    DIAMOND_TO_GOLD(1, "钻石兑换金币"),
    GOLD_TO_DIAMOND(2, "金币兑换钻石");

    private final Integer code;
    private final String desc;
}
