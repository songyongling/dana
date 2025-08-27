package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class GameListModel {
    /** 主键ID */
    @JsonProperty("id")
    private Integer id;

    /** 游戏ID */
    @JsonProperty("gameId")
    private String gameId;

    /** 游戏平台 */
    @JsonProperty("gamePlatform")
    private String gamePlatform;

    /** 游戏名称 */
    @JsonProperty("gameName")
    private String gameName;

    /** 游戏图标URL */
    @JsonProperty("gameIcon")
    private String gameIcon;

    /** 游戏链接 */
    @JsonProperty("gameLink")
    private String gameLink;

    /** 比例/倍率 */
    @JsonProperty("scale")
    private String scale;

    /** 排序序号 */
    @JsonProperty("seq")
    private Integer seq;
}
