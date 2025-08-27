package com.dana.live.dto;

import lombok.Data;

import java.util.Date;

@Data
public class UserExtDTO {
    private String userId; // 用户ID
    private String interests; // 兴趣标签（逗号分隔，如"music,game"）
    private String signature; // 个性签名
    private Integer allowStrangerMsg; // 是否允许陌生人私信：1-允许，0-禁止
    private Date createTime; // 信息创建时间
    private Date updateTime; // 最后更新时间
}
