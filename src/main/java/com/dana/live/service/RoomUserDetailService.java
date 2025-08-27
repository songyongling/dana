package com.dana.live.service;

import com.dana.live.dto.RoomUserDetailDTO;

public interface RoomUserDetailService {
    /**
     * 获取用户资料详情（含隐私控制）
     */
    RoomUserDetailDTO getRoomUserDetail(String tuid);
}

