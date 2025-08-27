package com.dana.live.dto;

import lombok.Data;

import java.util.List;

@Data
public class NobleConfigDTO {
    private Integer level;
    private String name;
    private String icon;
    private String description;
    private Long requiredPoints; // 升级/购买所需积分
    private List<String> privileges;
    private Integer validityDays; // 有效期（天）
}
