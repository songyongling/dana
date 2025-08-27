package com.dana.live.dto;

import lombok.AllArgsConstructor;
import lombok.Data;

import java.util.Date;

/**
 * 用户佩戴的道具DTO
 */
@Data
public class UserPropDTO {
    private String uid; // 用户ID
    private String did; // 道具ID
    private String title; // 道具名称
    private Body body;
    private Integer type; // 道具类型
    private Integer status; // 道具状态
    private Date createAt; // 创建时间
    private Date endTime; // 失效时间
    private Date updateAt; // 更新时间
    private Integer days; // 道具使用天数

    @Data
    @AllArgsConstructor
    public static class Body {
        private String intro; // 道具介绍
        private String url; // 道具3D模型URL
        private String mp4url; // 欢迎音频
        private String welcome; // 欢迎语录
        private String fusion; // 道具融合
    }
}