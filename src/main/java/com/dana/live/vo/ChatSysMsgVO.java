package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class ChatSysMsgVO {
    @JsonProperty("tm")
    private String tm;

    @JsonProperty("msg")
    private String msg;

    @JsonProperty("uid")
    private String uid;

    @JsonProperty("nickname")
    private String nickname;

    @JsonProperty("avatar")
    private String avatar;
}
