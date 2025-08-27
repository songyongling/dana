package com.dana.live.enums;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public enum MessageStatus {
    UNREAD(0, "未读"),
    READ(1, "已读"),
    DELETED(2, "已删除");

    private final Integer code;
    private final String desc;
}
