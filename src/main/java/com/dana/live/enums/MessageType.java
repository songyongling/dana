package com.dana.live.enums;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public enum MessageType {
    SYSTEM(1, "系统消息"),
    GIFT(2, "礼物消息"),
    COMMENT(3, "评论消息"),
    FOLLOW(4, "关注消息"),
    LIKE(5, "点赞消息");

    private final Integer code;
    private final String desc;
}