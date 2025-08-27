package com.dana.live.response;

import lombok.Data;

import java.util.Date;

@Data
public class UserAlbumResponse {
    private String maxCount = "9";
    private String uid;
    private String imgUrl;
    private Date createdAt;
    private Date updatedAt;
    private String id;
}
