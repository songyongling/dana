package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class TagVO {
    /** 标签ID */
    @JsonProperty("id")
    private Long id;

    /** 标签名称 */
    @JsonProperty("tagName")
    private String tagName;

    /** 标签颜色 */
    @JsonProperty("tagColor")
    private String tagColor;

    /** 创建时间 */
    @JsonProperty("createdAt")
    private Long createdAt;

    /** 更新时间 */
    @JsonProperty("updatedAt")
    private Long updatedAt;

    /** 是否选中 */
    @JsonProperty("selected")
    private Boolean selected;
}
