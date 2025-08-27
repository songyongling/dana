package com.dana.live.dto;

import lombok.Data;

@Data
public class UserDressDTO {
    private String dressId;
    private String name;
    private String icon;
    private String type;
    private Boolean isUsing;
    private String expireTime; // 过期时间（格式化）
    private Boolean isExpired; // 是否已过期
}
