package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class UserNumVO {
    @JsonProperty("concern")
    private Integer concern; // 关注数

    @JsonProperty("fans")
    private Integer fans; // 粉丝数

    @JsonProperty("visitor")
    private Integer visitor; // 访客数

    @JsonProperty("friends")
    private Integer friends; // 好友数
}
