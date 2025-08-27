package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class ActivityBoxRewardModel {
    @JsonProperty("id")
    private Integer id;

    @JsonProperty("groupKey")
    private String groupKey;

    /** 奖励类型（0:不中, 1:金币, 2:头饰, 3:座驾, 4:VIP, 5:气泡, 6:活动积分, 7:名片, 8:礼物, -1~-5:特殊） */
    @JsonProperty("type")
    private Integer type;

    @JsonProperty("giftId")
    private Integer giftId;

    @JsonProperty("numOrDay")
    private Integer numOrDay;

    @JsonProperty("worth")
    private Integer worth;

    @JsonProperty("expand")
    private String expand;

    @JsonProperty("channel")
    private Integer channel;

    @JsonProperty("key")
    private String key;

    @JsonProperty("rankKey")
    private String rankKey;

    @JsonProperty("name")
    private String name;

    @JsonProperty("resources")
    private String resources;

    @JsonProperty("sort")
    private Integer sort;

    @JsonProperty("uid")
    private String uid;

    @JsonProperty("boxType")
    private Integer boxType;

    @JsonProperty("originalData")
    private Object originalData;

    @JsonProperty("expandJson")
    private Object expandJson;

    @JsonProperty("p")
    private Integer p;

    @JsonProperty("expandAsJson")
    private Object expandAsJson;

    @JsonProperty("displayDimension")
    private String displayDimension;
}
