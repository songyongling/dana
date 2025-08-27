package com.dana.live.request;

import lombok.Data;

@Data
public class SaveLogRequest {
    private String event;
    protected String time;
    private String uid;
    private String extra;
}
