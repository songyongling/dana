package com.dana.live.dto;

import lombok.Data;

import java.util.Date;

@Data
public class UserDressJoinVO {
    // user_dress表字段
    private Long userDressId;       // 用户装扮记录ID
    private String dressId;        // 装扮ID（关联dress_config的id）
    private Integer isUsing;        // 是否正在使用（1-是，0-否）
    private Date expireTime; // 过期时间
    private Integer status;         // 状态（1-已拥有）

    // dress_config表字段
    private String name;            // 装扮名称
    private String url;             // 装扮图标URL
    private String type;           // 装扮类型
}
