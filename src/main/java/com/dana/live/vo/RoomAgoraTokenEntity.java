package com.dana.live.vo;

import lombok.Data;

@Data
public class RoomAgoraTokenEntity {
    private String uid;
    private String channel;
    private String token;
    private String expire;
}
