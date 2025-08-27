package com.dana.live.vo;

import lombok.Data;

/**
 * 用户扩展信息VO类
 */
@Data
public class ExtUserVO {
    private String uid;
    private String key;
    private String value;
    private Long createdAt;
    private Long updatedAt;
}
