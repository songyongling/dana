package com.dana.live.vo;

import lombok.Data;

@Data
public class UserInfoOfRank {
    public String userId;
    public String danaId;
    public String nickName;
    public String avatar;
    public Integer sex;
    public String country;
    public Integer rankVal;
    public Integer rankIndex;
    public Integer wealthLv;
    public Integer charmLv;
    public Integer nobleLevel;
}
