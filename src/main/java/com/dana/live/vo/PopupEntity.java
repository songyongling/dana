package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

import java.util.List;

@Data
public class PopupEntity {
    @JsonProperty("id")
    private String id;

    @JsonProperty("title")
    private String title;

    @JsonProperty("identify")
    private String identify;

    @JsonProperty("platform")
    private List<String> platform;

    @JsonProperty("packages")
    private List<String> packages;

    @JsonProperty("position")
    private String position;

    @JsonProperty("pic")
    private String pic;

    @JsonProperty("picW")
    private String picW;

    @JsonProperty("picH")
    private String picH;

    @JsonProperty("url")
    private String url;

    @JsonProperty("popupType")
    private String popupType;

    @JsonProperty("channel")
    private Object channel;
}
