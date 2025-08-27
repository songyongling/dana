package com.dana.live.request;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class UnBindRelationshipRequest {
    @JsonProperty("uid")
    private String uid;
    /** 对方ID */
    @JsonProperty("opposite_uid")
    private String oppositeUid;
}
