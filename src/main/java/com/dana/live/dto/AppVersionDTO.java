package com.dana.live.dto;

import lombok.Data;

@Data
public class AppVersionDTO {
    private String ver;
    private String url;
    private String body;
    private String publishStatus;
    private String channel;
}
