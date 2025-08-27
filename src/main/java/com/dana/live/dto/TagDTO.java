package com.dana.live.dto;

import lombok.Data;

@Data
public class TagDTO {
    private Integer id;
    private String name;
    private String category;
    private Boolean isSelected; // 是否被用户选中
}
