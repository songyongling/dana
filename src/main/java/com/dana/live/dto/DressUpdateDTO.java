package com.dana.live.dto;

import lombok.Data;

@Data
public class DressUpdateDTO {
    private String userId;
    private Integer dressId;
    private Boolean isUsing; // true-选中，false-卸下
}
