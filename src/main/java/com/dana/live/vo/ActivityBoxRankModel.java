package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class ActivityBoxRankModel {
    @JsonProperty("uid")
    private String uid;

    @JsonProperty("nobleLevel")
    private Integer nobleLevel;

    @JsonProperty("danaId")
    private String danaId;

    @JsonProperty("nickname")
    private String nickname;

    @JsonProperty("avatar")
    private String avatar;

    @JsonProperty("country")
    private String country;

    @JsonProperty("sex")
    private Integer sex;

    @JsonProperty("rank")
    private Integer rank;

    @JsonProperty("score")
    private Double score;

    @JsonProperty("sender")
    private Object sender;

    @JsonProperty("receiver")
    private Object receiver;
}
