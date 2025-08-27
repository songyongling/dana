package com.dana.live.request;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class RejectBindRelationshipRequest {
    /** 契约申请ID */
    @JsonProperty("id")
    private String id;
}
