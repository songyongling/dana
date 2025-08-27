package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;
import java.util.List;

@Data
public class OnlineListRankUserEntity {
    @JsonProperty("list")
    private List<OnlineRankUserVO> list;

    @JsonProperty("userRank")
    private OnlineRankUserVO userRank;

    @Data
    public static class OnlineRankUserVO {
        @JsonProperty("rid")
        private String rid;
        @JsonProperty("uid")
        private String uid;
        @JsonProperty("nickname")
        private String nickname;
        @JsonProperty("avatar")
        private String avatar;
        @JsonProperty("sex")
        private Object sex; // 支持{id: 1, name: '男'}等对象
        @JsonProperty("coinrank")
        private String coinrank;
        @JsonProperty("score")
        private Integer score;
        @JsonProperty("rank")
        private String rank;
        @JsonProperty("diff")
        private String diff; // 仅userRank有
        @JsonProperty("nobleLevel")
        private Integer nobleLevel;
        @JsonProperty("wealthLevel")
        private Integer wealthLevel;
        @JsonProperty("charmLevel")
        private Integer charmLevel;
        @JsonProperty("country")
        private String country;
        @JsonProperty("countryCode")
        private String countryCode;
        @JsonProperty("role")
        private String role;
        @JsonProperty("danaId")
        private String danaId;
    }
} 