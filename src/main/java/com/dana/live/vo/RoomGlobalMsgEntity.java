package com.dana.live.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

import java.util.List;

@Data
public class RoomGlobalMsgEntity {
    @JsonProperty("replace")
    private String replace;

    @JsonProperty("msgList")
    private List<GlobalMsgList> msgList;

    @JsonProperty("headline")
    private GlobalMsgList headline;
}
