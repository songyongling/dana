package com.dana.live.response;

import lombok.Data;

import java.util.Date;

@Data
public class UserInfoResponse {
    private Long uid;
    private String nickname;
    private String avatar;
    private String sex;
    private String desc;
    private String country;
    private String countryCode;
    private Date birthday;
}
