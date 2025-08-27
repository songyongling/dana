package com.dana.live.request;

import lombok.Data;

@Data
public class UserInfoRequest {
    private String nickname;
    private String desc;
    private String sex;
    private String birthday;
    private String headImg;
    private String country;
}
