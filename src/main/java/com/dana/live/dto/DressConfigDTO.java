package com.dana.live.dto;

import lombok.Data;

@Data
public class DressConfigDTO {
    private String uid; // 用户ID
    private String did; // 道具ID
    private String title; // 道具名称
    private UserPropDTO.Body body; // 道具信息
    private Integer type; // 道具类型
    private Integer status; // 道具状态
    private Long endTime; // 失效时间
    private Long updatedAt; // 更新时间
    private Integer days; // 道具使用天数
    private UserPropDTO.Body bodyDto; // 道具信息
}
