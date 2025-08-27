package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

import java.util.List;

@Data
public class RelationListVO {
    @JsonProperty("total")
    private Integer total; // 总数

    @JsonProperty("list")
    private List<RelationItemVO> list; // 关系列表

    @Data
    public static class RelationItemVO {
        @JsonProperty("uid")
        private String uid;

        @JsonProperty("nickname")
        private String nickname;

        @JsonProperty("avatar")
        private String avatar;

        @JsonProperty("sex")
        private Integer sex;

        @JsonProperty("relationType")
        private Integer relationType; // 关系类型（如关注、粉丝、好友等）
    }
}
