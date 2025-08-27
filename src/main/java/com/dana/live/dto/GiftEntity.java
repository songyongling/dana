package com.dana.live.dto;

import lombok.Data;

import java.util.List;

@Data
public class GiftEntity {
    private List<CategoryDTO> categories;
    private List<GiftDTO> configs;
}
