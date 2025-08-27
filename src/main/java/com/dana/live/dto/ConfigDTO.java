package com.dana.live.dto;

import lombok.Data;

@Data
public class ConfigDTO {
    private String id;
    private String cid;
    private String title;
    private String type;
    private String price;
    private Boolean isShow;
    private Integer sort;
}
