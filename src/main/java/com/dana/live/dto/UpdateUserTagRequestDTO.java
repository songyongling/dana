package com.dana.live.dto;

import lombok.Data;

import java.util.List;

@Data
public class UpdateUserTagRequestDTO {
    private String userId; // 用户ID
    private List<Integer> tagIds; // 选中的标签ID列表
}
