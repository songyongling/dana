package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

import java.util.List;

@Data
public class GiftWallVO {
    @JsonProperty("light")
    private String light;

    @JsonProperty("total")
    private String total;

    @JsonProperty("list")
    private List<GiftWallItemVO> list;

    @Data
    public static class GiftWallItemVO {
        @JsonProperty("giftId")
        private Long giftId;

        @JsonProperty("title")
        private String title;

        @JsonProperty("price")
        private Integer price;

        @JsonProperty("spic")
        private String spic;

        @JsonProperty("light")
        private Integer light;

        @JsonProperty("num")
        private Integer num;
    }
}