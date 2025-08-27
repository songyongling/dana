package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;
import java.util.List;

@Data
public class RoomOnlineMainModel {
    @JsonProperty("score")
    private String score;

    @JsonProperty("num")
    private Object num;

    @JsonProperty("list")
    private List<RoomOnlineModel> list;

    @Data
    public static class RoomOnlineModel {
        @JsonProperty("uid")
        private String uid;
        @JsonProperty("danaId")
        private String danaId;
        @JsonProperty("rid")
        private String rid;
        @JsonProperty("nickname")
        private String nickname;
        @JsonProperty("title")
        private String title;
        @JsonProperty("avatar")
        private String avatar;
        @JsonProperty("status")
        private Integer status;
        @JsonProperty("coinrank")
        private String coinrank;
        @JsonProperty("level")
        private Object level;
        @JsonProperty("beautyUid")
        private Object beautyUid;
        @JsonProperty("sex")
        private Integer sex;
        @JsonProperty("score")
        private Integer score;
        @JsonProperty("nobleLevel")
        private Integer nobleLevel;
        @JsonProperty("headImgNormal")
        private Object headImgNormal;
        @JsonProperty("headImg")
        private Object headImg;
        @JsonProperty("desc")
        private Object desc;
        @JsonProperty("coin")
        private Object coin;
        @JsonProperty("diamond")
        private Object diamond;
        @JsonProperty("nextLevelNum")
        private Object nextLevelNum;
        @JsonProperty("avatarFrameDressConfigId")
        private Object avatarFrameDressConfigId;
        @JsonProperty("bubbleDressConfigId")
        private Object bubbleDressConfigId;
        @JsonProperty("thisLevelNum")
        private Object thisLevelNum;
        @JsonProperty("rankLevel")
        private Object rankLevel;
        @JsonProperty("avatarFrame")
        private String avatarFrame;
        @JsonProperty("titleFrame")
        private String titleFrame;
        @JsonProperty("userType")
        private Object userType;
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
        private Boolean isBlack;
        private Boolean isMute;
        private List<String> medalList;
        private List<String> titleList;
        private Boolean isGuildMember;
        private String affiliatedGuildName;
    }
} 