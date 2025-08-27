package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

import java.util.List;

@Data
public class ActivityBoxModel {
    @JsonProperty("id")
    private Integer id;

    @JsonProperty("lv")
    private Integer lv;

    @JsonProperty("nowLv")
    private Integer nowLv;

    @JsonProperty("nextLv")
    private Integer nextLv;

    @JsonProperty("exp")
    private Double exp;

    @JsonProperty("nowExp")
    private Double nowExp;

    @JsonProperty("name")
    private String name;

    @JsonProperty("avatar")
    private String avatar;

    @JsonProperty("openUrl")
    private String openUrl;

    @JsonProperty("closeUrl")
    private String closeUrl;

    @JsonProperty("smallOpenUrl")
    private String smallOpenUrl;

    @JsonProperty("smallCloseUrl")
    private String smallCloseUrl;

    @JsonProperty("sort")
    private Integer sort;

    @JsonProperty("createTime")
    private Integer createTime;

    @JsonProperty("updateTime")
    private Integer updateTime;

    @JsonProperty("opUid")
    private String opUid;

    @JsonProperty("rewardList")
    private List<ActivityBoxRewardModel> rewardList;

    @JsonProperty("totalExp")
    private Double totalExp;

    @JsonProperty("time")
    private Integer time;

    @JsonProperty("rank")
    private List<ActivityBoxRankModel> rank;
}
