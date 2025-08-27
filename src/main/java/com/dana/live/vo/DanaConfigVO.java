package com.dana.live.vo;

import lombok.Data;

@Data
public class DanaConfigVO {
    private Integer publicChatLuckyMessageTimes;
    private Integer wealthLevelPublicChatLimit;
    private Integer charmLevelPublicChatLimit;
    private Integer wealthLevelMessageLimit;
    private Integer charmLevelMessageLimit;
    private Integer vipLevelPublicChatLimit;
    private Integer vipLevelMessageLimit;
    private Integer sendPublicChatPictureVipLevel;
    private String sendPublicChatPictureUrl;
    private Boolean snapchatLogin;
    private Integer googleLoginType;
}
