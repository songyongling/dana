package com.dana.live.dto;

import com.dana.live.entity.NobleConfig;
import lombok.Data;

import java.util.Date;

@Data
public class NobleDetailDTO {
    private Integer currentLevel; // 当前等级（0=非贵族）
    private String currentLevelName; // 等级名称（如"黄金贵族"）
    private String currentLevelIcon; // 等级图标
    private Date expireTime; // 过期时间（格式化）
    private Boolean isExpired; // 是否已过期
    private Long remainingPoints; // 距离下一等级还需积分
    private NobleConfig nextLevelConfig; // 下一等级配置（null表示最高等级）
    private String currentPrivileges; // 当前等级特权
}