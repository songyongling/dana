package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

import java.util.List;

@Data
public class MedalVO {
    @JsonProperty("id")
    private Integer id;

    @JsonProperty("medalId")
    private Integer medalId;

    @JsonProperty("name")
    private String name;

    @JsonProperty("pic")
    private String pic;

    @JsonProperty("smallPic")
    private String smallPic;

    @JsonProperty("dpic")
    private String dpic;

    @JsonProperty("description")
    private String description;

    @JsonProperty("state")
    private Integer state;

    @JsonProperty("userState")
    private Integer userState;

    @JsonProperty("groupId")
    private Integer groupId;

    @JsonProperty("groupName")
    private String groupName;

    @JsonProperty("obtainTime")
    private Integer obtainTime;

    @JsonProperty("list")
    private List<MedalVO> list; // 递归嵌套
}
