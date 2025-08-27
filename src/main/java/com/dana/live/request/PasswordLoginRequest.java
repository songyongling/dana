package com.dana.live.request;

import lombok.Data;

@Data
public class PasswordLoginRequest {
    private String phone;
    private String password;
    private String deviceId;
}
