package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class GlobalMsgList {
    @JsonProperty("tm")
    private String tm;

    @JsonProperty("headlineId")
    private String headlineId;

    @JsonProperty("msg")
    private String msg;

    @JsonProperty("coin")
    private String coin;

    @JsonProperty("uid")
    private String uid;

    @JsonProperty("coinrank")
    private String coinrank;

    @JsonProperty("nickname")
    private String nickname;

    @JsonProperty("avatar")
    private String avatar;

    @JsonProperty("countdown")
    private String countdown;

    @JsonProperty("liveUid")
    private String liveUid;
}
