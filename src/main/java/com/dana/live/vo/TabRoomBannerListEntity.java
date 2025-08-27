package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class TabRoomBannerListEntity {
    @JsonProperty("id")
    private Integer id;

    @JsonProperty("type")
    private Integer type;

    /** 1顶部 2中部 3尾部 */
    @JsonProperty("position")
    private Integer position;

    @JsonProperty("startTm")
    private Integer startTm;

    @JsonProperty("endTm")
    private Integer endTm;

    @JsonProperty("bodyMap")
    private BodyEntity bodyMap;
}
