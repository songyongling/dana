package com.dana.live.vo;

import lombok.Data;

@Data
public class RoomBackgroundEntity {
    private Integer id;
    private String name;
    private String url;
    private Long startAt;
    private Long endAt;
    private Integer sort;
    private String status;
}
