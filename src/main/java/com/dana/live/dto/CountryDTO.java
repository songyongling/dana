package com.dana.live.dto;

import lombok.Data;

@Data
public class CountryDTO {
    private Integer id; // 主键
    private String code; // 国家代码
    private String name; // 国家名称
    private String regionCode; // 电话区号
    private String icon; // 国旗图标URL
}
