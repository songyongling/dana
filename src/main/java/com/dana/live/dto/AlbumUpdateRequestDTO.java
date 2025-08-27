package com.dana.live.dto;

import lombok.Data;

@Data
public class AlbumUpdateRequestDTO {
    private String id; // 照片ID
    private Integer sortOrder; // 新排序序号
}
