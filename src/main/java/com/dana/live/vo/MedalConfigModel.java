package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

import java.util.List;

@Data
public class MedalConfigModel {

    /** 勋章分组/分类列表 */
    @JsonProperty("tabList")
    private List<MedalCateModel> tabList;

    /** 用户已获得的勋章数量 */
    @JsonProperty("obtainNum")
    private Integer obtainNum;

    /** 勋章配置列表 */
    @JsonProperty("configList")
    private List<MedalModel> configList;
}
