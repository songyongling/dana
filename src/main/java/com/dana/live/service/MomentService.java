package com.dana.live.service;

import com.dana.live.vo.RoomAgoraTokenEntity;

public interface MomentService {

    RoomAgoraTokenEntity getToken(String rid);
}
