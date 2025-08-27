package com.dana.live.common;

import lombok.AllArgsConstructor;
import lombok.Getter;

// 充值类型枚举
@Getter
@AllArgsConstructor
public enum RechargeType {
    GOLD(1, "金币充值"),
    DIAMOND(2, "钻石充值");

    private final Integer code;
    private final String desc;

    public static String getDescByCode(Integer code) {
        if (code == null) return "";
        for (RechargeType type : values()) {
            if (type.getCode().equals(code)) {
                return type.getDesc();
            }
        }
        return "";
    }
}
