package com.dana.live.response;

import lombok.Data;

@Data
public class OpenAppResponse {
    private String userId;
    private String userName;
    private String token;
    private String expireTime;
}
