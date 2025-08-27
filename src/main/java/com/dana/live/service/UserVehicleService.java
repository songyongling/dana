package com.dana.live.service;

import com.dana.live.dto.UserPropDTO;

import java.util.List;

public interface UserVehicleService {
    /**
     * 获取用户当前佩戴的座驾
     */
    List<UserPropDTO> getUserWearingVehicle(String userId);
}