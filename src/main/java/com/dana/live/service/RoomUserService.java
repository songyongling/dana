package com.dana.live.service;

import com.dana.live.vo.OtherInfoVO;

public interface RoomUserService {
    /**
     * 获取用户在房间中的资料卡信息
     */
    OtherInfoVO getRoomUserInfo(String roomId, String userId);
}

