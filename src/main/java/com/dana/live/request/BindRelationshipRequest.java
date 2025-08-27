package com.dana.live.request;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class BindRelationshipRequest {
    @JsonProperty("id")
    private String id;
}
