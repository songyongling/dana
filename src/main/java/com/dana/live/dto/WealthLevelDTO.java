package com.dana.live.dto;

import lombok.Data;

@Data
public class WealthLevelDTO {
    private Integer currentLevel;
    private String currentLevelName;
    private String currentLevelIcon;
    private Long currentWealth;
    private Long nextLevelRequired;
    private Integer remainingWealth; // 距离下一等级还需财富值
    private String currentPrivileges;
}
