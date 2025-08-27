package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class MedalCateModel {
    /** 分类ID */
    @JsonProperty("id")
    private Integer id;

    /** 分类名称 */
    @JsonProperty("name")
    private String name;
}
