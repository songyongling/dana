package com.dana.live.dto;

import lombok.Data;

@Data
public class BuyNobleRequestDTO {
    private String userId; // 购买用户ID
    private Integer targetLevel; // 目标等级（需>=当前等级）
}
