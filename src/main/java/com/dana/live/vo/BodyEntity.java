package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class BodyEntity {
    @JsonProperty("banner")
    private String banner;

    @JsonProperty("h5url")
    private String h5url;

    @JsonProperty("title")
    private String title;

    @JsonProperty("skip_url")
    private String skipUrl;

    @JsonProperty("skip_type")
    private String skipType;
}
