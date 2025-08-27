package com.dana.live.dto;

import lombok.Data;

@Data
public class AlbumAddRequestDTO {
    private String userId; // 用户ID
    private String imageUrl; // 图片URL
    private String thumbnailUrl; // 缩略图URL
    private String description; // 图片描述
    private Integer sortOrder; // 排序序号
}
